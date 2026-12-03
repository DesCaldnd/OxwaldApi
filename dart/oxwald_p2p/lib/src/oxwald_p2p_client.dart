import 'dart:async';
import 'dart:math' as math;

import 'package:oxwald_proto/oxwald_proto.dart';

import 'group_key_bundle_verifier.dart';
import 'p2p_transport.dart';

class _CachedKeyEntry {
  _CachedKeyEntry(this.keys, this.cachedAt);
  final VerifiedGroupKeys keys;
  final DateTime cachedAt;
}

/// High-level client for device registration, heartbeats, verified E2E group
/// public key bundles, and auto-reconnecting P2P peer discovery.
class OxwaldP2PClient {
  OxwaldP2PClient({
    required P2PTransport transport,
    required GroupKeyBundleVerifier keyVerifier,
    this.initialReconnectDelay = const Duration(milliseconds: 500),
    this.maxReconnectDelay = const Duration(seconds: 30),
    this.reconnectBackoffFactor = 2.0,
    this.keyCacheTtl = const Duration(minutes: 5),
    DateTime Function()? clock,
  })  : _transport = transport,
        _keyVerifier = keyVerifier,
        _clock = clock ?? _defaultClock;

  static DateTime _defaultClock() => DateTime.now().toUtc();

  final P2PTransport _transport;
  final GroupKeyBundleVerifier _keyVerifier;
  final Duration initialReconnectDelay;
  final Duration maxReconnectDelay;
  final double reconnectBackoffFactor;
  final Duration keyCacheTtl;
  final DateTime Function() _clock;

  final Map<String, _CachedKeyEntry> _keyCache = <String, _CachedKeyEntry>{};
  final Set<StreamController<PeerEvent>> _activeWatchControllers =
      <StreamController<PeerEvent>>{};

  Timer? _heartbeatTimer;
  bool _disposed = false;

  /// Whether periodic device heartbeat is currently running.
  bool get isHeartbeatActive => _heartbeatTimer != null;

  /// Registers the current device and its Ed25519/X25519 public keys.
  Future<Device> registerDevice({
    required String name,
    required DevicePlatform platform,
    required List<int> ed25519PublicKey,
    required List<int> x25519PublicKey,
    List<String> capabilities = const <String>[],
    List<String> lanEndpoints = const <String>[],
  }) {
    return _transport.registerDevice(
      RegisterDeviceRequest(
        name: name,
        platform: platform,
        ed25519Pub: ed25519PublicKey,
        x25519Pub: x25519PublicKey,
        capabilities: capabilities,
        lanEndpoints: lanEndpoints,
      ),
    );
  }

  /// Starts sending periodic device heartbeats on [interval].
  ///
  /// Replaces any previously active heartbeat timer.
  void startHeartbeat({
    required String deviceId,
    Duration interval = const Duration(seconds: 30),
    List<String> Function()? capabilitiesProvider,
    List<String> Function()? lanEndpointsProvider,
    void Function(Object error, StackTrace stackTrace)? onError,
    bool sendImmediately = true,
  }) {
    stopHeartbeat();
    if (_disposed) return;

    Future<void> tick() async {
      if (_disposed) return;
      try {
        await _transport.updateDeviceHeartbeat(
          UpdateDeviceHeartbeatRequest(
            deviceId: deviceId,
            capabilities: capabilitiesProvider?.call() ?? const <String>[],
            lanEndpoints: lanEndpointsProvider?.call() ?? const <String>[],
          ),
        );
      } catch (e, st) {
        onError?.call(e, st);
      }
    }

    if (sendImmediately) {
      unawaited(tick());
    }
    _heartbeatTimer = Timer.periodic(interval, (_) {
      unawaited(tick());
    });
  }

  /// Stops periodic device heartbeats if active.
  void stopHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
  }

  /// Lists devices registered to the authenticated user.
  Future<List<Device>> listMyDevices({bool includeRevoked = false}) {
    return _transport.listMyDevices(includeRevoked: includeRevoked);
  }

  /// Revokes a registered device by [deviceId].
  Future<RevokeDeviceResponse> revokeDevice(
    String deviceId, {
    String reason = '',
  }) {
    return _transport.revokeDevice(
      RevokeDeviceRequest(deviceId: deviceId, reason: reason),
    );
  }

  /// Fetches, cryptographically verifies, and caches active device public keys
  /// for the specified [groupType] and [groupId].
  ///
  /// Pass `GroupType.GROUP_TYPE_UNSPECIFIED` and empty `groupId` to query the
  /// caller's own devices.
  Future<VerifiedGroupKeys> getGroupDeviceKeys(
    GroupType groupType,
    String groupId, {
    bool forceRefresh = false,
    bool fallbackToCacheOnError = true,
  }) async {
    final cacheKey = '${groupType.value}:$groupId';
    final now = _clock().toUtc();
    final cached = _keyCache[cacheKey];

    if (!forceRefresh && cached != null && _isCacheFresh(cached, now)) {
      return cached.keys;
    }

    try {
      final bundle = await _transport.listGroupDeviceKeys(
        ListGroupDeviceKeysRequest(
          groupType: groupType,
          groupId: groupId,
        ),
      );
      final verified = await _keyVerifier.verify(bundle);
      _keyCache[cacheKey] = _CachedKeyEntry(verified, _clock().toUtc());
      return verified;
    } catch (_) {
      if (fallbackToCacheOnError &&
          cached != null &&
          _isBundleNotExpired(cached.keys, now)) {
        return cached.keys;
      }
      rethrow;
    }
  }

  /// Clears the local verified group key cache.
  void clearKeyCache() => _keyCache.clear();

  /// Publishes a P2P network endpoint for the current device and application.
  Future<PeerEndpoint> publishEndpoint({
    required String deviceId,
    required String appId,
    required List<String> addresses,
    List<String> capabilities = const <String>[],
    Map<String, String> metadata = const <String, String>{},
    int ttlSec = 120,
  }) {
    final request = PublishP2PEndpointRequest(
      deviceId: deviceId,
      appId: appId,
      addresses: addresses,
      capabilities: capabilities,
      ttlSec: ttlSec,
    );
    request.metadata.addAll(metadata);
    return _transport.publishP2PEndpoint(request);
  }

  /// Watches P2P peer presence events for a group with automatic reconnect and
  /// exponential backoff whenever the underlying stream errors or closes.
  Stream<PeerEvent> watchGroupPeers(
    GroupType groupType,
    String groupId, {
    String appId = '',
    void Function(Object error, Duration nextRetryDelay)? onReconnect,
  }) {
    late final StreamController<PeerEvent> controller;
    StreamSubscription<PeerEvent>? activeSub;
    Timer? retryTimer;
    var cancelled = false;
    var attempt = 0;

    Duration computeDelay(int retryAttempt) {
      final scaledMs = initialReconnectDelay.inMilliseconds *
          math.pow(reconnectBackoffFactor, retryAttempt);
      final clampedMs = math.min(
        scaledMs.round(),
        maxReconnectDelay.inMilliseconds,
      );
      return Duration(milliseconds: math.max(1, clampedMs));
    }

    void connect() {
      if (cancelled || _disposed || controller.isClosed) return;
      final request = WatchGroupPeersRequest(
        groupType: groupType,
        groupId: groupId,
        appId: appId,
      );

      void scheduleReconnect(Object reason) {
        if (cancelled || _disposed || controller.isClosed) return;
        activeSub = null;
        final delay = computeDelay(attempt);
        attempt++;
        onReconnect?.call(reason, delay);
        retryTimer?.cancel();
        retryTimer = Timer(delay, connect);
      }

      try {
        final stream = _transport.watchGroupPeers(request);
        activeSub = stream.listen(
          (event) {
            attempt = 0; // Reset backoff after receiving a live event.
            if (!controller.isClosed) {
              controller.add(event);
            }
          },
          onError: (Object error, StackTrace stackTrace) {
            scheduleReconnect(error);
          },
          onDone: () {
            scheduleReconnect(StateError('WatchGroupPeers stream closed'));
          },
          cancelOnError: true,
        );
      } catch (e) {
        scheduleReconnect(e);
      }
    }

    controller = StreamController<PeerEvent>(
      onListen: () {
        _activeWatchControllers.add(controller);
        connect();
      },
      onCancel: () async {
        cancelled = true;
        retryTimer?.cancel();
        retryTimer = null;
        await activeSub?.cancel();
        activeSub = null;
        _activeWatchControllers.remove(controller);
      },
    );

    return controller.stream;
  }

  /// Stops active heartbeats and closes all active peer discovery streams.
  Future<void> dispose() async {
    _disposed = true;
    stopHeartbeat();
    final controllers = _activeWatchControllers.toList(growable: false);
    _activeWatchControllers.clear();
    for (final controller in controllers) {
      await controller.close();
    }
  }

  bool _isCacheFresh(_CachedKeyEntry entry, DateTime now) {
    if (now.difference(entry.cachedAt) >= keyCacheTtl) {
      return false;
    }
    return _isBundleNotExpired(entry.keys, now);
  }

  bool _isBundleNotExpired(VerifiedGroupKeys keys, DateTime now) {
    final expiresAt = keys.expiresAt;
    if (expiresAt == null) return true;
    return now.isBefore(expiresAt);
  }
}

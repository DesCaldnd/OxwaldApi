import 'package:grpc/grpc.dart' show CallOptions;
import 'package:oxwald_proto/oxwald_proto.dart';

/// Pluggable transport abstraction for delivering [PulseEvent] batches.
abstract interface class PulseTransport {
  /// Sends a batch of up to 500 [events] to the OxwaldPulse ingestion service.
  Future<IngestBatchResponse> ingestBatch(List<PulseEvent> events);
}

/// gRPC implementation of [PulseTransport] backed by [PulseIngestServiceClient].
class GrpcPulseTransport implements PulseTransport {
  /// Generated gRPC client stub for `oxwald.pulse.v1.PulseIngestService`.
  final PulseIngestServiceClient client;

  /// Optional provider invoked per request to attach dynamic [CallOptions]
  /// (for example, Bearer authentication metadata or per-call deadlines).
  final CallOptions? Function()? callOptionsProvider;

  /// Creates a gRPC transport wrapping [client].
  const GrpcPulseTransport(
    this.client, {
    this.callOptionsProvider,
  });

  @override
  Future<IngestBatchResponse> ingestBatch(List<PulseEvent> events) {
    final request = IngestBatchRequest(events: events);
    return client.ingestBatch(request, options: callOptionsProvider?.call());
  }
}

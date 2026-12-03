/// Pure-Dart authentication SDK for the Oxwald ecosystem.
///
/// Supports 1-click Android/Desktop SSO, RFC 8252 loopback OAuth fallback,
/// PKCE S256, Ed25519 device-bound 180-day sliding refresh sessions,
/// QR login with number matching, and 30-day Ed25519-signed OfflinePassport.
library;

export 'package:oxwald_proto/oxwald_proto.dart'
    show
        AppTier,
        ApproveQrLoginRequest,
        ApproveQrLoginResponse,
        AuthServiceClient,
        IssueOfflinePassportRequest,
        IssueOfflinePassportResponse,
        OfflinePassport,
        PollQrLoginRequest,
        PollQrLoginResponse,
        QrLoginState,
        QrLoginStatus,
        StartQrLoginRequest,
        StartQrLoginResponse;

export 'src/android_sso.dart';
export 'src/auth_client.dart';
export 'src/desktop_sso.dart';
export 'src/device_key_manager.dart';
export 'src/loopback_oauth.dart';
export 'src/models.dart';
export 'src/offline_passport.dart';
export 'src/pkce.dart';
export 'src/secure_storage.dart';
export 'src/token_exchange.dart';

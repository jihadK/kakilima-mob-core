import 'package:flutter/services.dart' show appFlavor;

import '../api/kl_api.dart';

/// Lingkungan aplikasi.
enum KlFlavor { dev, prod }

/// Konfigurasi dari flavor Android + `--dart-define` / `--dart-define-from-file`.
///
/// Tidak ada kredensial di sini. Nilai yang dibaca:
/// - `APP_ENV`       : `dev` atau `prod`. Bila kosong, ikut flavor build
///                     (`--flavor dev|prod`); tanpa keduanya = `dev`.
/// - `API_BASE_URL`  : alamat API lengkap dengan `/api/v1`.
///   Bawaan dev: `http://10.0.2.2:8000/api/v1` (emulator Android -> laptop).
///   Wajib diisi untuk `prod` dan harus `https://`.
class KlEnv {
  const KlEnv({required this.flavor, required this.apiBaseUrl});

  /// Membaca nilai saat kompilasi. Melempar [StateError] bila konfigurasi prod tidak sah.
  factory KlEnv.fromEnvironment() {
    const definedEnv = String.fromEnvironment('APP_ENV');
    const rawUrl = String.fromEnvironment('API_BASE_URL');
    final rawFlavor = definedEnv.isNotEmpty ? definedEnv : (appFlavor ?? 'dev');
    final flavor = rawFlavor == 'prod' ? KlFlavor.prod : KlFlavor.dev;
    final url = rawUrl.isNotEmpty
        ? rawUrl
        : (flavor == KlFlavor.dev ? defaultDevBaseUrl : '');
    final env = KlEnv(flavor: flavor, apiBaseUrl: url);
    env.validate();
    return env;
  }

  static const defaultDevBaseUrl = 'http://10.0.2.2:8000/api/v1';

  final KlFlavor flavor;
  final String apiBaseUrl;

  bool get isDev => flavor == KlFlavor.dev;
  bool get isProd => flavor == KlFlavor.prod;

  void validate() {
    final uri = Uri.tryParse(apiBaseUrl);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      throw StateError(
        'API_BASE_URL tidak sah: "$apiBaseUrl". Isi lewat --dart-define=API_BASE_URL=...',
      );
    }
    if (isProd && uri.scheme != 'https') {
      throw StateError('API_BASE_URL untuk prod wajib https.');
    }
  }
}

/// Identitas klien untuk header PLAN-01 §7.1 / spec: `X-App-Id`, `X-App-Version`,
/// `X-App-Platform`, `X-Timezone`, `X-Install-Id`. Setiap app meng-override
/// `klClientInfoProvider` dengan hasil `loadKlClientInfo()`.
class KlClientInfo {
  const KlClientInfo({
    required this.app,
    required this.appVersion,
    this.platform = 'android',
    this.timezone,
    this.installId,
  });

  /// App pengirim (enum hasil generate: `CUSTOMER` / `MERCHANT`).
  final AppId app;

  /// `MAJOR.MINOR.PATCH` (D-21). Nilai lain membuat server menjawab 426.
  final String appVersion;
  final String platform;

  /// Zona IANA HP (mis. `Asia/Makassar`). Null = header tidak dikirim.
  final String? timezone;

  /// UUID acak per instalasi untuk rate limit endpoint publik (§7.1a).
  /// Bukan id perangkat. Null = header tidak dikirim.
  final String? installId;

  /// Nilai kabel `X-App-Id` sesuai spec.
  String get appWireName => klWireName(app);

  bool get isMerchant => app == AppId.MERCHANT;
}

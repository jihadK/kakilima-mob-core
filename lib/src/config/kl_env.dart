import 'package:flutter/services.dart' show appFlavor;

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
          'API_BASE_URL tidak sah: "$apiBaseUrl". Isi lewat --dart-define=API_BASE_URL=...');
    }
    if (isProd && uri.scheme != 'https') {
      throw StateError('API_BASE_URL untuk prod wajib https.');
    }
  }
}

/// Identitas klien untuk header `X-App-Version`, `X-App-Platform`, `X-Timezone`
/// (PLAN-01 §7.1). Setiap app meng-override `klClientInfoProvider`.
class KlClientInfo {
  const KlClientInfo({
    required this.appVersion,
    this.platform = 'android',
    this.timezone,
  });

  final String appVersion;
  final String platform;

  /// Zona IANA HP (mis. `Asia/Makassar`). Null = header tidak dikirim.
  final String? timezone;
}

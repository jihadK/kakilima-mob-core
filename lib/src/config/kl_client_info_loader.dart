import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'kl_env.dart';

/// Membaca versi app (package_info_plus) dan zona IANA HP (flutter_timezone)
/// untuk header `X-App-Version` dan `X-Timezone` (PLAN-01 §7.1).
///
/// Panggil sekali di `main()` setelah `WidgetsFlutterBinding.ensureInitialized()`.
/// Bila plugin gagal, header tetap terkirim dengan nilai cadangan (versi
/// [fallbackVersion], zona tidak dikirim) agar app tidak macet saat dibuka.
Future<KlClientInfo> loadKlClientInfo({
  String platform = 'android',
  String fallbackVersion = '0.0.0',
}) async {
  var version = fallbackVersion;
  String? timezone;
  try {
    final info = await PackageInfo.fromPlatform();
    if (info.version.isNotEmpty) version = info.version;
  } catch (_) {
    // biarkan cadangan
  }
  try {
    final tz = await FlutterTimezone.getLocalTimezone();
    if (tz.identifier.isNotEmpty) timezone = tz.identifier;
  } catch (_) {
    // biarkan null: server memakai zona bawaan
  }
  return KlClientInfo(appVersion: version, platform: platform, timezone: timezone);
}

import 'dart:math';

import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/kl_api.dart';
import 'kl_env.dart';

/// Membaca versi app (package_info_plus), zona IANA HP (flutter_timezone), dan
/// id instalasi untuk header PLAN-01 §7.1.
///
/// Panggil sekali di `main()` setelah `WidgetsFlutterBinding.ensureInitialized()`.
/// Bila plugin gagal, header tetap terkirim dengan nilai cadangan (versi
/// [fallbackVersion], zona tidak dikirim) agar app tidak macet saat dibuka.
Future<KlClientInfo> loadKlClientInfo({
  required AppId app,
  required SharedPreferences prefs,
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
  return KlClientInfo(
    app: app,
    appVersion: normalizeAppVersion(version),
    platform: platform,
    timezone: timezone,
    installId: await loadOrCreateInstallId(prefs),
  );
}

/// Kunci SharedPreferences untuk id instalasi.
const klInstallIdKey = 'kl_install_id';

/// Id instalasi (UUID v4 acak) — dibuat sekali saat app pertama dibuka, hilang
/// bila app dihapus. Bukan id perangkat/IMEI/iklan (§7.1a).
Future<String> loadOrCreateInstallId(
  SharedPreferences prefs, {
  Random? random,
}) async {
  final existing = prefs.getString(klInstallIdKey);
  if (existing != null && isUuid(existing)) return existing;
  final id = generateUuidV4(random ?? Random.secure());
  await prefs.setString(klInstallIdKey, id);
  return id;
}

/// UUID versi 4 (RFC 9562) dari [random].
String generateUuidV4(Random random) {
  final bytes = List<int>.generate(16, (_) => random.nextInt(256));
  bytes[6] = (bytes[6] & 0x0f) | 0x40;
  bytes[8] = (bytes[8] & 0x3f) | 0x80;
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
      '${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
}

final _uuidPattern = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
  caseSensitive: false,
);

bool isUuid(String value) => _uuidPattern.hasMatch(value);

/// `X-App-Version` wajib `angka.angka.angka` (+metadata boleh, D-21). Versi
/// flavor dev ber-akhiran `-dev` (versionNameSuffix) diubah jadi `+dev` agar
/// tetap sah dan tidak dibaca server sebagai versi rusak (426).
String normalizeAppVersion(String raw) {
  final match = RegExp(r'^(\d+\.\d+\.\d+)(.*)$').firstMatch(raw.trim());
  if (match == null) return raw.trim();
  final core = match.group(1)!;
  final rest = match.group(2)!.replaceFirst(RegExp(r'^[-+]'), '');
  final meta = rest.replaceAll(RegExp(r'[^0-9A-Za-z.-]'), '');
  return meta.isEmpty ? core : '$core+$meta';
}

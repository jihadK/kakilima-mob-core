import 'dart:convert';

import 'package:built_value/serializer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/kl_api.dart';
import '../error/kl_api_exception.dart';
import '../util/app_version.dart';
import 'kl_env.dart';

/// Kode parameter publik E10 (`params`, D-28). Satu-satunya tempat kunci
/// bertitik ditulis di app; kunci yang tidak dikenal diabaikan.
abstract final class KlParamCode {
  static const lokasiIntervalKirimDetik = 'lokasi.interval_kirim_detik';
  static const lokasiJarakKirimMeter = 'lokasi.jarak_kirim_meter';
  static const lokasiMangkalRadiusM = 'lokasi.mangkal_radius_m';
  static const pesananRadiusAntarDefaultKm = 'pesanan.radius_antar_default_km';
  static const cariRadiusDefaultKm = 'cari.radius_default_km';
}

/// Pembungkus bertipe di atas `AppConfig` hasil generate.
class KlAppConfig {
  const KlAppConfig(this.raw, {this.fromCache = false});

  final AppConfig raw;

  /// True bila dibaca dari salinan terakhir di HP (E10 gagal karena offline).
  final bool fromCache;

  AppInfo get app => raw.app;

  Object? _value(String code) => raw.params[code]?.oneOf.value;

  /// Nilai INT/MONEY/PERCENT; null bila tidak ada / bentuk lain.
  int? intParam(String code) {
    final v = _value(code);
    return v is num ? v.toInt() : null;
  }

  /// Nilai DECIMAL.
  double? doubleParam(String code) {
    final v = _value(code);
    return v is num ? v.toDouble() : null;
  }

  /// Nilai TIME `"HH:mm"`.
  String? timeParam(String code) {
    final v = _value(code);
    return v is String ? v : null;
  }

  /// Nilai DAY_TIME `{"days_before", "time"}`.
  DayTimeValue? dayTimeParam(String code) {
    final v = _value(code);
    return v is DayTimeValue ? v : null;
  }

  /// Versi app ini di bawah `min_version` → layar H13.
  bool requiresUpdate(String appVersion) =>
      isBelowMinVersion(appVersion, raw.app.minVersion);

  /// Ada versi lebih baru (belum wajib).
  bool hasNewerVersion(String appVersion) =>
      isBelowMinVersion(appVersion, raw.app.latestVersion);
}

/// Membaca E10 (`GET /app-config`) dan menyimpan salinan terakhir di HP,
/// sehingga app tetap bisa dibuka saat sinyal hilang (H01 offline ramah).
class KlAppConfigRepository {
  KlAppConfigRepository({
    required this.api,
    required this.prefs,
    required this.clientInfo,
  });

  static const cacheKey = 'kl_app_config_cache';

  final KakilimaApi api;
  final SharedPreferences prefs;
  final KlClientInfo clientInfo;

  /// Ambil dari server. Bila gagal dan ada salinan, kembalikan salinan
  /// (`fromCache: true`). Tanpa salinan melempar [KlApiException].
  Future<KlAppConfig> load() async {
    try {
      final res = await api.getSistemApi().getAppConfig(xAppId: clientInfo.app);
      final config = res.data!.data;
      await _save(config);
      return KlAppConfig(config);
    } catch (e) {
      final err = KlApiException.from(e);
      // Offline, timeout, 429, atau gangguan server: pakai salinan terakhir
      // bila ada agar pengguna tidak tertahan di layar pembuka.
      final cached = readCache();
      if (cached != null) return KlAppConfig(cached, fromCache: true);
      throw err;
    }
  }

  AppConfig? readCache() {
    final raw = prefs.getString(cacheKey);
    if (raw == null) return null;
    try {
      return standardSerializers.deserialize(
        jsonDecode(raw),
        specifiedType: const FullType(AppConfig),
      ) as AppConfig?;
    } catch (_) {
      return null;
    }
  }

  Future<void> _save(AppConfig config) async {
    final json = standardSerializers.serialize(
      config,
      specifiedType: const FullType(AppConfig),
    );
    await prefs.setString(cacheKey, jsonEncode(json));
  }
}

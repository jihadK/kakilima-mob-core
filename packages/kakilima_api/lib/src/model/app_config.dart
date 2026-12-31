//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/timezone_info.dart';
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/param_value.dart';
import 'package:kakilima_api/src/model/app_info.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'app_config.g.dart';

/// AppConfig
///
/// Properties:
/// * [params] - Parameter sistem publik (§6.5, `is_public`) sebagai map **kode bertitik → nilai** (D-28), tanpa properti per kunci: parameter publik baru tidak mengubah spec. Bentuk nilai mengikuti `value_type` parameter: INT/MONEY/PERCENT = bilangan bulat, DECIMAL = bilangan (mis. `2.0`), TIME = teks `\"HH:mm\"`, DAY_TIME = objek `{\"days_before\": 1, \"time\": \"20:00\"}`. `kontak.*` tidak pernah ada di sini — nomor bantuan dikirim sebagai `app.support_whatsapp` (D-19). Kunci rilis 1: `lokasi.interval_kirim_detik`, `lokasi.jarak_kirim_meter`, `lokasi.mangkal_radius_m`, `pesanan.radius_antar_default_km`, `cari.radius_default_km`. App membaca lewat konstanta kode & pembaca bertipe di `kakilima_core` dan mengabaikan kunci yang tidak dikenal.
/// * [app]
/// * [serverTime]
/// * [updatedAt] - Waktu terakhir parameter publik berubah.
/// * [timezones]
@BuiltValue()
abstract class AppConfig implements Built<AppConfig, AppConfigBuilder> {
  /// Parameter sistem publik (§6.5, `is_public`) sebagai map **kode bertitik → nilai** (D-28), tanpa properti per kunci: parameter publik baru tidak mengubah spec. Bentuk nilai mengikuti `value_type` parameter: INT/MONEY/PERCENT = bilangan bulat, DECIMAL = bilangan (mis. `2.0`), TIME = teks `\"HH:mm\"`, DAY_TIME = objek `{\"days_before\": 1, \"time\": \"20:00\"}`. `kontak.*` tidak pernah ada di sini — nomor bantuan dikirim sebagai `app.support_whatsapp` (D-19). Kunci rilis 1: `lokasi.interval_kirim_detik`, `lokasi.jarak_kirim_meter`, `lokasi.mangkal_radius_m`, `pesanan.radius_antar_default_km`, `cari.radius_default_km`. App membaca lewat konstanta kode & pembaca bertipe di `kakilima_core` dan mengabaikan kunci yang tidak dikenal.
  @BuiltValueField(wireName: r'params')
  BuiltMap<String, ParamValue> get params;

  @BuiltValueField(wireName: r'app')
  AppInfo get app;

  @BuiltValueField(wireName: r'server_time')
  DateTime get serverTime;

  /// Waktu terakhir parameter publik berubah.
  @BuiltValueField(wireName: r'updated_at')
  DateTime get updatedAt;

  @BuiltValueField(wireName: r'timezones')
  BuiltList<TimezoneInfo> get timezones;

  AppConfig._();

  factory AppConfig([void updates(AppConfigBuilder b)]) = _$AppConfig;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AppConfigBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AppConfig> get serializer => _$AppConfigSerializer();
}

class _$AppConfigSerializer implements PrimitiveSerializer<AppConfig> {
  @override
  final Iterable<Type> types = const [AppConfig, _$AppConfig];

  @override
  final String wireName = r'AppConfig';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AppConfig object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'params';
    yield serializers.serialize(
      object.params,
      specifiedType:
          const FullType(BuiltMap, [FullType(String), FullType(ParamValue)]),
    );
    yield r'app';
    yield serializers.serialize(
      object.app,
      specifiedType: const FullType(AppInfo),
    );
    yield r'server_time';
    yield serializers.serialize(
      object.serverTime,
      specifiedType: const FullType(DateTime),
    );
    yield r'updated_at';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'timezones';
    yield serializers.serialize(
      object.timezones,
      specifiedType: const FullType(BuiltList, [FullType(TimezoneInfo)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AppConfig object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object,
            specifiedType: specifiedType)
        .toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AppConfigBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'params':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(
                BuiltMap, [FullType(String), FullType(ParamValue)]),
          ) as BuiltMap<String, ParamValue>;
          result.params.replace(valueDes);
          break;
        case r'app':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AppInfo),
          ) as AppInfo;
          result.app.replace(valueDes);
          break;
        case r'server_time':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.serverTime = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
          break;
        case r'timezones':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TimezoneInfo)]),
          ) as BuiltList<TimezoneInfo>;
          result.timezones.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AppConfig deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AppConfigBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

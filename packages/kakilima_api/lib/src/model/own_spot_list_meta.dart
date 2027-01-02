//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/timezone_label.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:kakilima_api/src/model/spot_auto_removed.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'own_spot_list_meta.g.dart';

/// OwnSpotListMeta
///
/// Properties:
/// * [count]
/// * [max] - Batas tempat aktif per lapak (konfigurasi, awal 10).
/// * [replaceCandidate] - Saat tempat sudah penuh (`count ≥ max`): tempat yang akan dihapus otomatis bila pedagang menyimpan tempat baru dari lokasi (KPT-139 — bukan utama, tanpa jadwal, tidak sedang dipakai, paling lama tidak dipakai), agar H25 bisa menulis \"Tempat baru akan menggantikan {nama}\". `null` bila belum penuh, atau penuh tetapi tidak ada yang bisa diganti (tempat baru akan ditolak 422).
/// * [timezone]
/// * [timezoneLabel]
@BuiltValue()
abstract class OwnSpotListMeta
    implements Built<OwnSpotListMeta, OwnSpotListMetaBuilder> {
  @BuiltValueField(wireName: r'count')
  int get count;

  /// Batas tempat aktif per lapak (konfigurasi, awal 10).
  @BuiltValueField(wireName: r'max')
  int get max;

  /// Saat tempat sudah penuh (`count ≥ max`): tempat yang akan dihapus otomatis bila pedagang menyimpan tempat baru dari lokasi (KPT-139 — bukan utama, tanpa jadwal, tidak sedang dipakai, paling lama tidak dipakai), agar H25 bisa menulis \"Tempat baru akan menggantikan {nama}\". `null` bila belum penuh, atau penuh tetapi tidak ada yang bisa diganti (tempat baru akan ditolak 422).
  @BuiltValueField(wireName: r'replace_candidate')
  SpotAutoRemoved? get replaceCandidate;

  @BuiltValueField(wireName: r'timezone')
  TimezoneId get timezone;
  // enum timezoneEnum {  Asia/Jakarta,  Asia/Makassar,  Asia/Jayapura,  };

  @BuiltValueField(wireName: r'timezone_label')
  TimezoneLabel get timezoneLabel;
  // enum timezoneLabelEnum {  WIB,  WITA,  WIT,  };

  OwnSpotListMeta._();

  factory OwnSpotListMeta([void updates(OwnSpotListMetaBuilder b)]) =
      _$OwnSpotListMeta;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OwnSpotListMetaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OwnSpotListMeta> get serializer =>
      _$OwnSpotListMetaSerializer();
}

class _$OwnSpotListMetaSerializer
    implements PrimitiveSerializer<OwnSpotListMeta> {
  @override
  final Iterable<Type> types = const [OwnSpotListMeta, _$OwnSpotListMeta];

  @override
  final String wireName = r'OwnSpotListMeta';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OwnSpotListMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'count';
    yield serializers.serialize(
      object.count,
      specifiedType: const FullType(int),
    );
    yield r'max';
    yield serializers.serialize(
      object.max,
      specifiedType: const FullType(int),
    );
    yield r'replace_candidate';
    yield object.replaceCandidate == null
        ? null
        : serializers.serialize(
            object.replaceCandidate,
            specifiedType: const FullType.nullable(SpotAutoRemoved),
          );
    yield r'timezone';
    yield serializers.serialize(
      object.timezone,
      specifiedType: const FullType(TimezoneId),
    );
    yield r'timezone_label';
    yield serializers.serialize(
      object.timezoneLabel,
      specifiedType: const FullType(TimezoneLabel),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OwnSpotListMeta object, {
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
    required OwnSpotListMetaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.count = valueDes;
          break;
        case r'max':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.max = valueDes;
          break;
        case r'replace_candidate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SpotAutoRemoved),
          ) as SpotAutoRemoved?;
          if (valueDes == null) continue;
          result.replaceCandidate.replace(valueDes);
          break;
        case r'timezone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimezoneId),
          ) as TimezoneId;
          result.timezone = valueDes;
          break;
        case r'timezone_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimezoneLabel),
          ) as TimezoneLabel;
          result.timezoneLabel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OwnSpotListMeta deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OwnSpotListMetaBuilder();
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

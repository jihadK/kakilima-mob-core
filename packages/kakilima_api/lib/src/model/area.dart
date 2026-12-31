//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/area_level.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'area.g.dart';

/// Area
///
/// Properties:
/// * [id]
/// * [code] - Kode wilayah resmi Kemendagri.
/// * [level]
/// * [name]
/// * [label] - Nama lengkap untuk tampilan: kelurahan \"Sukajadi, Kec. Sukajadi, Kota Bandung\"; kecamatan \"Kec. Sukajadi, Kota Bandung\".
/// * [lat] - Lintang titik pusat (pusat peta & pencarian).
/// * [lng]
/// * [timezone]
@BuiltValue()
abstract class Area implements Built<Area, AreaBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  /// Kode wilayah resmi Kemendagri.
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'level')
  AreaLevel get level;
  // enum levelEnum {  KELURAHAN,  KECAMATAN,  };

  @BuiltValueField(wireName: r'name')
  String get name;

  /// Nama lengkap untuk tampilan: kelurahan \"Sukajadi, Kec. Sukajadi, Kota Bandung\"; kecamatan \"Kec. Sukajadi, Kota Bandung\".
  @BuiltValueField(wireName: r'label')
  String get label;

  /// Lintang titik pusat (pusat peta & pencarian).
  @BuiltValueField(wireName: r'lat')
  num get lat;

  @BuiltValueField(wireName: r'lng')
  num get lng;

  @BuiltValueField(wireName: r'timezone')
  TimezoneId get timezone;
  // enum timezoneEnum {  Asia/Jakarta,  Asia/Makassar,  Asia/Jayapura,  };

  Area._();

  factory Area([void updates(AreaBuilder b)]) = _$Area;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AreaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Area> get serializer => _$AreaSerializer();
}

class _$AreaSerializer implements PrimitiveSerializer<Area> {
  @override
  final Iterable<Type> types = const [Area, _$Area];

  @override
  final String wireName = r'Area';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Area object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'level';
    yield serializers.serialize(
      object.level,
      specifiedType: const FullType(AreaLevel),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
    );
    yield r'lat';
    yield serializers.serialize(
      object.lat,
      specifiedType: const FullType(num),
    );
    yield r'lng';
    yield serializers.serialize(
      object.lng,
      specifiedType: const FullType(num),
    );
    yield r'timezone';
    yield serializers.serialize(
      object.timezone,
      specifiedType: const FullType(TimezoneId),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Area object, {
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
    required AreaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'level':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AreaLevel),
          ) as AreaLevel;
          result.level = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
          break;
        case r'lat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.lat = valueDes;
          break;
        case r'lng':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.lng = valueDes;
          break;
        case r'timezone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimezoneId),
          ) as TimezoneId;
          result.timezone = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Area deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AreaBuilder();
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

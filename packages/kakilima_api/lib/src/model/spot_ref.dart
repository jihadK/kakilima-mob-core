//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'spot_ref.g.dart';

/// Tempat mangkal yang dipakai baris ini.
///
/// Properties:
/// * [id]
/// * [name]
/// * [landmark]
/// * [areaLabel] - AT3-23: nama daerah teks bebas tempat itu bila ada, selain itu nama kelurahan/kecamatan resmi, selain itu alamat; `null` bila semuanya kosong.
@BuiltValue()
abstract class SpotRef implements Built<SpotRef, SpotRefBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'landmark')
  String? get landmark;

  /// AT3-23: nama daerah teks bebas tempat itu bila ada, selain itu nama kelurahan/kecamatan resmi, selain itu alamat; `null` bila semuanya kosong.
  @BuiltValueField(wireName: r'area_label')
  String? get areaLabel;

  SpotRef._();

  factory SpotRef([void updates(SpotRefBuilder b)]) = _$SpotRef;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SpotRefBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SpotRef> get serializer => _$SpotRefSerializer();
}

class _$SpotRefSerializer implements PrimitiveSerializer<SpotRef> {
  @override
  final Iterable<Type> types = const [SpotRef, _$SpotRef];

  @override
  final String wireName = r'SpotRef';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SpotRef object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'landmark';
    yield object.landmark == null
        ? null
        : serializers.serialize(
            object.landmark,
            specifiedType: const FullType.nullable(String),
          );
    yield r'area_label';
    yield object.areaLabel == null
        ? null
        : serializers.serialize(
            object.areaLabel,
            specifiedType: const FullType.nullable(String),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    SpotRef object, {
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
    required SpotRefBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'landmark':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.landmark = valueDes;
          break;
        case r'area_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.areaLabel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SpotRef deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SpotRefBuilder();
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

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'spot_auto_removed.g.dart';

/// Tempat lama yang dihapus otomatis karena batas 10 (KPT-139) — toast \"Tempat lama {nama} dihapus\".
///
/// Properties:
/// * [id]
/// * [name]
@BuiltValue()
abstract class SpotAutoRemoved
    implements Built<SpotAutoRemoved, SpotAutoRemovedBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  SpotAutoRemoved._();

  factory SpotAutoRemoved([void updates(SpotAutoRemovedBuilder b)]) =
      _$SpotAutoRemoved;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SpotAutoRemovedBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SpotAutoRemoved> get serializer =>
      _$SpotAutoRemovedSerializer();
}

class _$SpotAutoRemovedSerializer
    implements PrimitiveSerializer<SpotAutoRemoved> {
  @override
  final Iterable<Type> types = const [SpotAutoRemoved, _$SpotAutoRemoved];

  @override
  final String wireName = r'SpotAutoRemoved';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SpotAutoRemoved object, {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    SpotAutoRemoved object, {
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
    required SpotAutoRemovedBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SpotAutoRemoved deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SpotAutoRemovedBuilder();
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

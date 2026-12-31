//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_me_body.g.dart';

/// UpdateMeBody
///
/// Properties:
/// * [name]
@BuiltValue()
abstract class UpdateMeBody
    implements Built<UpdateMeBody, UpdateMeBodyBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  UpdateMeBody._();

  factory UpdateMeBody([void updates(UpdateMeBodyBuilder b)]) = _$UpdateMeBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdateMeBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdateMeBody> get serializer => _$UpdateMeBodySerializer();
}

class _$UpdateMeBodySerializer implements PrimitiveSerializer<UpdateMeBody> {
  @override
  final Iterable<Type> types = const [UpdateMeBody, _$UpdateMeBody];

  @override
  final String wireName = r'UpdateMeBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdateMeBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdateMeBody object, {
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
    required UpdateMeBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
  UpdateMeBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdateMeBodyBuilder();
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

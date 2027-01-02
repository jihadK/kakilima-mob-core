//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'delivery_now_body.g.dart';

/// DeliveryNowBody
///
/// Properties:
/// * [available]
@BuiltValue()
abstract class DeliveryNowBody
    implements Built<DeliveryNowBody, DeliveryNowBodyBuilder> {
  @BuiltValueField(wireName: r'available')
  bool get available;

  DeliveryNowBody._();

  factory DeliveryNowBody([void updates(DeliveryNowBodyBuilder b)]) =
      _$DeliveryNowBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DeliveryNowBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DeliveryNowBody> get serializer =>
      _$DeliveryNowBodySerializer();
}

class _$DeliveryNowBodySerializer
    implements PrimitiveSerializer<DeliveryNowBody> {
  @override
  final Iterable<Type> types = const [DeliveryNowBody, _$DeliveryNowBody];

  @override
  final String wireName = r'DeliveryNowBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DeliveryNowBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'available';
    yield serializers.serialize(
      object.available,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DeliveryNowBody object, {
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
    required DeliveryNowBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.available = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DeliveryNowBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DeliveryNowBodyBuilder();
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

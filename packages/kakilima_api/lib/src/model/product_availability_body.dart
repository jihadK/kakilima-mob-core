//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_availability_body.g.dart';

/// ProductAvailabilityBody
///
/// Properties:
/// * [isAvailable]
@BuiltValue()
abstract class ProductAvailabilityBody
    implements Built<ProductAvailabilityBody, ProductAvailabilityBodyBuilder> {
  @BuiltValueField(wireName: r'is_available')
  bool get isAvailable;

  ProductAvailabilityBody._();

  factory ProductAvailabilityBody(
          [void updates(ProductAvailabilityBodyBuilder b)]) =
      _$ProductAvailabilityBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductAvailabilityBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductAvailabilityBody> get serializer =>
      _$ProductAvailabilityBodySerializer();
}

class _$ProductAvailabilityBodySerializer
    implements PrimitiveSerializer<ProductAvailabilityBody> {
  @override
  final Iterable<Type> types = const [
    ProductAvailabilityBody,
    _$ProductAvailabilityBody
  ];

  @override
  final String wireName = r'ProductAvailabilityBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductAvailabilityBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'is_available';
    yield serializers.serialize(
      object.isAvailable,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductAvailabilityBody object, {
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
    required ProductAvailabilityBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'is_available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isAvailable = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductAvailabilityBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductAvailabilityBodyBuilder();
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

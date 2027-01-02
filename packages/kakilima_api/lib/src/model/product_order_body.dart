//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_order_body.g.dart';

/// ProductOrderBody
///
/// Properties:
/// * [ids]
@BuiltValue()
abstract class ProductOrderBody
    implements Built<ProductOrderBody, ProductOrderBodyBuilder> {
  @BuiltValueField(wireName: r'ids')
  BuiltList<int> get ids;

  ProductOrderBody._();

  factory ProductOrderBody([void updates(ProductOrderBodyBuilder b)]) =
      _$ProductOrderBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductOrderBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductOrderBody> get serializer =>
      _$ProductOrderBodySerializer();
}

class _$ProductOrderBodySerializer
    implements PrimitiveSerializer<ProductOrderBody> {
  @override
  final Iterable<Type> types = const [ProductOrderBody, _$ProductOrderBody];

  @override
  final String wireName = r'ProductOrderBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductOrderBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ids';
    yield serializers.serialize(
      object.ids,
      specifiedType: const FullType(BuiltList, [FullType(int)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductOrderBody object, {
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
    required ProductOrderBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(int)]),
          ) as BuiltList<int>;
          result.ids.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductOrderBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductOrderBodyBuilder();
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

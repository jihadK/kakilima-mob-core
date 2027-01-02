//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/own_product.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'own_product_response.g.dart';

/// OwnProductResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class OwnProductResponse
    implements Built<OwnProductResponse, OwnProductResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  OwnProduct get data;

  OwnProductResponse._();

  factory OwnProductResponse([void updates(OwnProductResponseBuilder b)]) =
      _$OwnProductResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OwnProductResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OwnProductResponse> get serializer =>
      _$OwnProductResponseSerializer();
}

class _$OwnProductResponseSerializer
    implements PrimitiveSerializer<OwnProductResponse> {
  @override
  final Iterable<Type> types = const [OwnProductResponse, _$OwnProductResponse];

  @override
  final String wireName = r'OwnProductResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OwnProductResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(OwnProduct),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OwnProductResponse object, {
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
    required OwnProductResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OwnProduct),
          ) as OwnProduct;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OwnProductResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OwnProductResponseBuilder();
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

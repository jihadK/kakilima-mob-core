//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/seller_home.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_home_response.g.dart';

/// SellerHomeResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class SellerHomeResponse
    implements Built<SellerHomeResponse, SellerHomeResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  SellerHome get data;

  SellerHomeResponse._();

  factory SellerHomeResponse([void updates(SellerHomeResponseBuilder b)]) =
      _$SellerHomeResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerHomeResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerHomeResponse> get serializer =>
      _$SellerHomeResponseSerializer();
}

class _$SellerHomeResponseSerializer
    implements PrimitiveSerializer<SellerHomeResponse> {
  @override
  final Iterable<Type> types = const [SellerHomeResponse, _$SellerHomeResponse];

  @override
  final String wireName = r'SellerHomeResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerHomeResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(SellerHome),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerHomeResponse object, {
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
    required SellerHomeResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellerHome),
          ) as SellerHome;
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
  SellerHomeResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerHomeResponseBuilder();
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

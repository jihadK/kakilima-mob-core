//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/seller_registration_result.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_registration_result_response.g.dart';

/// SellerRegistrationResultResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class SellerRegistrationResultResponse
    implements
        Built<SellerRegistrationResultResponse,
            SellerRegistrationResultResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  SellerRegistrationResult get data;

  SellerRegistrationResultResponse._();

  factory SellerRegistrationResultResponse(
          [void updates(SellerRegistrationResultResponseBuilder b)]) =
      _$SellerRegistrationResultResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerRegistrationResultResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerRegistrationResultResponse> get serializer =>
      _$SellerRegistrationResultResponseSerializer();
}

class _$SellerRegistrationResultResponseSerializer
    implements PrimitiveSerializer<SellerRegistrationResultResponse> {
  @override
  final Iterable<Type> types = const [
    SellerRegistrationResultResponse,
    _$SellerRegistrationResultResponse
  ];

  @override
  final String wireName = r'SellerRegistrationResultResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerRegistrationResultResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(SellerRegistrationResult),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerRegistrationResultResponse object, {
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
    required SellerRegistrationResultResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellerRegistrationResult),
          ) as SellerRegistrationResult;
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
  SellerRegistrationResultResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerRegistrationResultResponseBuilder();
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

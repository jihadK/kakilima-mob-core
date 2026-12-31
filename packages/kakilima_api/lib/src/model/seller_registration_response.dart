//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/seller_registration.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_registration_response.g.dart';

/// SellerRegistrationResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class SellerRegistrationResponse
    implements
        Built<SellerRegistrationResponse, SellerRegistrationResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  SellerRegistration get data;

  SellerRegistrationResponse._();

  factory SellerRegistrationResponse(
          [void updates(SellerRegistrationResponseBuilder b)]) =
      _$SellerRegistrationResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerRegistrationResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerRegistrationResponse> get serializer =>
      _$SellerRegistrationResponseSerializer();
}

class _$SellerRegistrationResponseSerializer
    implements PrimitiveSerializer<SellerRegistrationResponse> {
  @override
  final Iterable<Type> types = const [
    SellerRegistrationResponse,
    _$SellerRegistrationResponse
  ];

  @override
  final String wireName = r'SellerRegistrationResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerRegistrationResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(SellerRegistration),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerRegistrationResponse object, {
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
    required SellerRegistrationResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellerRegistration),
          ) as SellerRegistration;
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
  SellerRegistrationResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerRegistrationResponseBuilder();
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

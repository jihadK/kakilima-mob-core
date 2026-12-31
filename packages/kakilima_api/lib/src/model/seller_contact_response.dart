//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/seller_contact.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_contact_response.g.dart';

/// SellerContactResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class SellerContactResponse
    implements Built<SellerContactResponse, SellerContactResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  SellerContact get data;

  SellerContactResponse._();

  factory SellerContactResponse(
      [void updates(SellerContactResponseBuilder b)]) = _$SellerContactResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerContactResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerContactResponse> get serializer =>
      _$SellerContactResponseSerializer();
}

class _$SellerContactResponseSerializer
    implements PrimitiveSerializer<SellerContactResponse> {
  @override
  final Iterable<Type> types = const [
    SellerContactResponse,
    _$SellerContactResponse
  ];

  @override
  final String wireName = r'SellerContactResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerContactResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(SellerContact),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerContactResponse object, {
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
    required SellerContactResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellerContact),
          ) as SellerContact;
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
  SellerContactResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerContactResponseBuilder();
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

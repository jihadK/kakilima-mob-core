//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/otp_request_data.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'otp_request_response.g.dart';

/// OtpRequestResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class OtpRequestResponse
    implements Built<OtpRequestResponse, OtpRequestResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  OtpRequestData get data;

  OtpRequestResponse._();

  factory OtpRequestResponse([void updates(OtpRequestResponseBuilder b)]) =
      _$OtpRequestResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OtpRequestResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OtpRequestResponse> get serializer =>
      _$OtpRequestResponseSerializer();
}

class _$OtpRequestResponseSerializer
    implements PrimitiveSerializer<OtpRequestResponse> {
  @override
  final Iterable<Type> types = const [OtpRequestResponse, _$OtpRequestResponse];

  @override
  final String wireName = r'OtpRequestResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OtpRequestResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(OtpRequestData),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OtpRequestResponse object, {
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
    required OtpRequestResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OtpRequestData),
          ) as OtpRequestData;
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
  OtpRequestResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OtpRequestResponseBuilder();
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

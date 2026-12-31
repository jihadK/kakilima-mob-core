//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/auth_token_data.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_token_response.g.dart';

/// AuthTokenResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class AuthTokenResponse
    implements Built<AuthTokenResponse, AuthTokenResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  AuthTokenData get data;

  AuthTokenResponse._();

  factory AuthTokenResponse([void updates(AuthTokenResponseBuilder b)]) =
      _$AuthTokenResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthTokenResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthTokenResponse> get serializer =>
      _$AuthTokenResponseSerializer();
}

class _$AuthTokenResponseSerializer
    implements PrimitiveSerializer<AuthTokenResponse> {
  @override
  final Iterable<Type> types = const [AuthTokenResponse, _$AuthTokenResponse];

  @override
  final String wireName = r'AuthTokenResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthTokenResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(AuthTokenData),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthTokenResponse object, {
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
    required AuthTokenResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AuthTokenData),
          ) as AuthTokenData;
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
  AuthTokenResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthTokenResponseBuilder();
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

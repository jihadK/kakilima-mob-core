//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/token_scope.dart';
import 'package:kakilima_api/src/model/me.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_token_data.g.dart';

/// AuthTokenData
///
/// Properties:
/// * [token] - Token polos — hanya muncul sekali.
/// * [tokenType]
/// * [scope]
/// * [expiresAt]
/// * [isNewUser] - true bila akun baru dibuat oleh permintaan ini.
/// * [user]
@BuiltValue()
abstract class AuthTokenData
    implements Built<AuthTokenData, AuthTokenDataBuilder> {
  /// Token polos — hanya muncul sekali.
  @BuiltValueField(wireName: r'token')
  String get token;

  @BuiltValueField(wireName: r'token_type')
  AuthTokenDataTokenTypeEnum get tokenType;
  // enum tokenTypeEnum {  Bearer,  };

  @BuiltValueField(wireName: r'scope')
  TokenScope get scope;
  // enum scopeEnum {  pembeli,  pedagang,  };

  @BuiltValueField(wireName: r'expires_at')
  DateTime get expiresAt;

  /// true bila akun baru dibuat oleh permintaan ini.
  @BuiltValueField(wireName: r'is_new_user')
  bool get isNewUser;

  @BuiltValueField(wireName: r'user')
  Me get user;

  AuthTokenData._();

  factory AuthTokenData([void updates(AuthTokenDataBuilder b)]) =
      _$AuthTokenData;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthTokenDataBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthTokenData> get serializer =>
      _$AuthTokenDataSerializer();
}

class _$AuthTokenDataSerializer implements PrimitiveSerializer<AuthTokenData> {
  @override
  final Iterable<Type> types = const [AuthTokenData, _$AuthTokenData];

  @override
  final String wireName = r'AuthTokenData';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthTokenData object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'token';
    yield serializers.serialize(
      object.token,
      specifiedType: const FullType(String),
    );
    yield r'token_type';
    yield serializers.serialize(
      object.tokenType,
      specifiedType: const FullType(AuthTokenDataTokenTypeEnum),
    );
    yield r'scope';
    yield serializers.serialize(
      object.scope,
      specifiedType: const FullType(TokenScope),
    );
    yield r'expires_at';
    yield serializers.serialize(
      object.expiresAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'is_new_user';
    yield serializers.serialize(
      object.isNewUser,
      specifiedType: const FullType(bool),
    );
    yield r'user';
    yield serializers.serialize(
      object.user,
      specifiedType: const FullType(Me),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthTokenData object, {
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
    required AuthTokenDataBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.token = valueDes;
          break;
        case r'token_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AuthTokenDataTokenTypeEnum),
          ) as AuthTokenDataTokenTypeEnum;
          result.tokenType = valueDes;
          break;
        case r'scope':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TokenScope),
          ) as TokenScope;
          result.scope = valueDes;
          break;
        case r'expires_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.expiresAt = valueDes;
          break;
        case r'is_new_user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isNewUser = valueDes;
          break;
        case r'user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Me),
          ) as Me;
          result.user.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuthTokenData deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthTokenDataBuilder();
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

class AuthTokenDataTokenTypeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'Bearer')
  static const AuthTokenDataTokenTypeEnum bearer =
      _$authTokenDataTokenTypeEnum_bearer;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const AuthTokenDataTokenTypeEnum unknownDefaultOpenApi =
      _$authTokenDataTokenTypeEnum_unknownDefaultOpenApi;

  static Serializer<AuthTokenDataTokenTypeEnum> get serializer =>
      _$authTokenDataTokenTypeEnumSerializer;

  const AuthTokenDataTokenTypeEnum._(String name) : super(name);

  static BuiltSet<AuthTokenDataTokenTypeEnum> get values =>
      _$authTokenDataTokenTypeEnumValues;
  static AuthTokenDataTokenTypeEnum valueOf(String name) =>
      _$authTokenDataTokenTypeEnumValueOf(name);
}

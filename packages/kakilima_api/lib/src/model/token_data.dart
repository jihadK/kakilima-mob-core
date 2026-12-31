//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/token_scope.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'token_data.g.dart';

/// TokenData
///
/// Properties:
/// * [token] - Token polos — hanya muncul sekali. Simpan aman di HP; jangan pernah dicatat ke log.
/// * [tokenType]
/// * [scope]
/// * [expiresAt]
@BuiltValue()
abstract class TokenData implements Built<TokenData, TokenDataBuilder> {
  /// Token polos — hanya muncul sekali. Simpan aman di HP; jangan pernah dicatat ke log.
  @BuiltValueField(wireName: r'token')
  String get token;

  @BuiltValueField(wireName: r'token_type')
  TokenDataTokenTypeEnum get tokenType;
  // enum tokenTypeEnum {  Bearer,  };

  @BuiltValueField(wireName: r'scope')
  TokenScope get scope;
  // enum scopeEnum {  pembeli,  pedagang,  };

  @BuiltValueField(wireName: r'expires_at')
  DateTime get expiresAt;

  TokenData._();

  factory TokenData([void updates(TokenDataBuilder b)]) = _$TokenData;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TokenDataBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TokenData> get serializer => _$TokenDataSerializer();
}

class _$TokenDataSerializer implements PrimitiveSerializer<TokenData> {
  @override
  final Iterable<Type> types = const [TokenData, _$TokenData];

  @override
  final String wireName = r'TokenData';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TokenData object, {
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
      specifiedType: const FullType(TokenDataTokenTypeEnum),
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
  }

  @override
  Object serialize(
    Serializers serializers,
    TokenData object, {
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
    required TokenDataBuilder result,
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
            specifiedType: const FullType(TokenDataTokenTypeEnum),
          ) as TokenDataTokenTypeEnum;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TokenData deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TokenDataBuilder();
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

class TokenDataTokenTypeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'Bearer')
  static const TokenDataTokenTypeEnum bearer = _$tokenDataTokenTypeEnum_bearer;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const TokenDataTokenTypeEnum unknownDefaultOpenApi =
      _$tokenDataTokenTypeEnum_unknownDefaultOpenApi;

  static Serializer<TokenDataTokenTypeEnum> get serializer =>
      _$tokenDataTokenTypeEnumSerializer;

  const TokenDataTokenTypeEnum._(String name) : super(name);

  static BuiltSet<TokenDataTokenTypeEnum> get values =>
      _$tokenDataTokenTypeEnumValues;
  static TokenDataTokenTypeEnum valueOf(String name) =>
      _$tokenDataTokenTypeEnumValueOf(name);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_data.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TokenDataTokenTypeEnum _$tokenDataTokenTypeEnum_bearer =
    const TokenDataTokenTypeEnum._('bearer');
const TokenDataTokenTypeEnum _$tokenDataTokenTypeEnum_unknownDefaultOpenApi =
    const TokenDataTokenTypeEnum._('unknownDefaultOpenApi');

TokenDataTokenTypeEnum _$tokenDataTokenTypeEnumValueOf(String name) {
  switch (name) {
    case 'bearer':
      return _$tokenDataTokenTypeEnum_bearer;
    case 'unknownDefaultOpenApi':
      return _$tokenDataTokenTypeEnum_unknownDefaultOpenApi;
    default:
      return _$tokenDataTokenTypeEnum_unknownDefaultOpenApi;
  }
}

final BuiltSet<TokenDataTokenTypeEnum> _$tokenDataTokenTypeEnumValues =
    BuiltSet<TokenDataTokenTypeEnum>(const <TokenDataTokenTypeEnum>[
  _$tokenDataTokenTypeEnum_bearer,
  _$tokenDataTokenTypeEnum_unknownDefaultOpenApi,
]);

Serializer<TokenDataTokenTypeEnum> _$tokenDataTokenTypeEnumSerializer =
    _$TokenDataTokenTypeEnumSerializer();

class _$TokenDataTokenTypeEnumSerializer
    implements PrimitiveSerializer<TokenDataTokenTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'bearer': 'Bearer',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'Bearer': 'bearer',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[TokenDataTokenTypeEnum];
  @override
  final String wireName = 'TokenDataTokenTypeEnum';

  @override
  Object serialize(Serializers serializers, TokenDataTokenTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TokenDataTokenTypeEnum deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TokenDataTokenTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$TokenData extends TokenData {
  @override
  final String token;
  @override
  final TokenDataTokenTypeEnum tokenType;
  @override
  final TokenScope scope;
  @override
  final DateTime expiresAt;

  factory _$TokenData([void Function(TokenDataBuilder)? updates]) =>
      (TokenDataBuilder()..update(updates))._build();

  _$TokenData._(
      {required this.token,
      required this.tokenType,
      required this.scope,
      required this.expiresAt})
      : super._();
  @override
  TokenData rebuild(void Function(TokenDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TokenDataBuilder toBuilder() => TokenDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TokenData &&
        token == other.token &&
        tokenType == other.tokenType &&
        scope == other.scope &&
        expiresAt == other.expiresAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, token.hashCode);
    _$hash = $jc(_$hash, tokenType.hashCode);
    _$hash = $jc(_$hash, scope.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TokenData')
          ..add('token', token)
          ..add('tokenType', tokenType)
          ..add('scope', scope)
          ..add('expiresAt', expiresAt))
        .toString();
  }
}

class TokenDataBuilder implements Builder<TokenData, TokenDataBuilder> {
  _$TokenData? _$v;

  String? _token;
  String? get token => _$this._token;
  set token(String? token) => _$this._token = token;

  TokenDataTokenTypeEnum? _tokenType;
  TokenDataTokenTypeEnum? get tokenType => _$this._tokenType;
  set tokenType(TokenDataTokenTypeEnum? tokenType) =>
      _$this._tokenType = tokenType;

  TokenScope? _scope;
  TokenScope? get scope => _$this._scope;
  set scope(TokenScope? scope) => _$this._scope = scope;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  TokenDataBuilder() {
    TokenData._defaults(this);
  }

  TokenDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _token = $v.token;
      _tokenType = $v.tokenType;
      _scope = $v.scope;
      _expiresAt = $v.expiresAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TokenData other) {
    _$v = other as _$TokenData;
  }

  @override
  void update(void Function(TokenDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TokenData build() => _build();

  _$TokenData _build() {
    final _$result = _$v ??
        _$TokenData._(
          token: BuiltValueNullFieldError.checkNotNull(
              token, r'TokenData', 'token'),
          tokenType: BuiltValueNullFieldError.checkNotNull(
              tokenType, r'TokenData', 'tokenType'),
          scope: BuiltValueNullFieldError.checkNotNull(
              scope, r'TokenData', 'scope'),
          expiresAt: BuiltValueNullFieldError.checkNotNull(
              expiresAt, r'TokenData', 'expiresAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

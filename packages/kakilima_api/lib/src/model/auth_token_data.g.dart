// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_token_data.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AuthTokenDataTokenTypeEnum _$authTokenDataTokenTypeEnum_bearer =
    const AuthTokenDataTokenTypeEnum._('bearer');
const AuthTokenDataTokenTypeEnum
    _$authTokenDataTokenTypeEnum_unknownDefaultOpenApi =
    const AuthTokenDataTokenTypeEnum._('unknownDefaultOpenApi');

AuthTokenDataTokenTypeEnum _$authTokenDataTokenTypeEnumValueOf(String name) {
  switch (name) {
    case 'bearer':
      return _$authTokenDataTokenTypeEnum_bearer;
    case 'unknownDefaultOpenApi':
      return _$authTokenDataTokenTypeEnum_unknownDefaultOpenApi;
    default:
      return _$authTokenDataTokenTypeEnum_unknownDefaultOpenApi;
  }
}

final BuiltSet<AuthTokenDataTokenTypeEnum> _$authTokenDataTokenTypeEnumValues =
    BuiltSet<AuthTokenDataTokenTypeEnum>(const <AuthTokenDataTokenTypeEnum>[
  _$authTokenDataTokenTypeEnum_bearer,
  _$authTokenDataTokenTypeEnum_unknownDefaultOpenApi,
]);

Serializer<AuthTokenDataTokenTypeEnum> _$authTokenDataTokenTypeEnumSerializer =
    _$AuthTokenDataTokenTypeEnumSerializer();

class _$AuthTokenDataTokenTypeEnumSerializer
    implements PrimitiveSerializer<AuthTokenDataTokenTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'bearer': 'Bearer',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'Bearer': 'bearer',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[AuthTokenDataTokenTypeEnum];
  @override
  final String wireName = 'AuthTokenDataTokenTypeEnum';

  @override
  Object serialize(Serializers serializers, AuthTokenDataTokenTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AuthTokenDataTokenTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AuthTokenDataTokenTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AuthTokenData extends AuthTokenData {
  @override
  final String token;
  @override
  final AuthTokenDataTokenTypeEnum tokenType;
  @override
  final TokenScope scope;
  @override
  final DateTime expiresAt;
  @override
  final bool isNewUser;
  @override
  final Me user;

  factory _$AuthTokenData([void Function(AuthTokenDataBuilder)? updates]) =>
      (AuthTokenDataBuilder()..update(updates))._build();

  _$AuthTokenData._(
      {required this.token,
      required this.tokenType,
      required this.scope,
      required this.expiresAt,
      required this.isNewUser,
      required this.user})
      : super._();
  @override
  AuthTokenData rebuild(void Function(AuthTokenDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthTokenDataBuilder toBuilder() => AuthTokenDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthTokenData &&
        token == other.token &&
        tokenType == other.tokenType &&
        scope == other.scope &&
        expiresAt == other.expiresAt &&
        isNewUser == other.isNewUser &&
        user == other.user;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, token.hashCode);
    _$hash = $jc(_$hash, tokenType.hashCode);
    _$hash = $jc(_$hash, scope.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, isNewUser.hashCode);
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthTokenData')
          ..add('token', token)
          ..add('tokenType', tokenType)
          ..add('scope', scope)
          ..add('expiresAt', expiresAt)
          ..add('isNewUser', isNewUser)
          ..add('user', user))
        .toString();
  }
}

class AuthTokenDataBuilder
    implements Builder<AuthTokenData, AuthTokenDataBuilder> {
  _$AuthTokenData? _$v;

  String? _token;
  String? get token => _$this._token;
  set token(String? token) => _$this._token = token;

  AuthTokenDataTokenTypeEnum? _tokenType;
  AuthTokenDataTokenTypeEnum? get tokenType => _$this._tokenType;
  set tokenType(AuthTokenDataTokenTypeEnum? tokenType) =>
      _$this._tokenType = tokenType;

  TokenScope? _scope;
  TokenScope? get scope => _$this._scope;
  set scope(TokenScope? scope) => _$this._scope = scope;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  bool? _isNewUser;
  bool? get isNewUser => _$this._isNewUser;
  set isNewUser(bool? isNewUser) => _$this._isNewUser = isNewUser;

  MeBuilder? _user;
  MeBuilder get user => _$this._user ??= MeBuilder();
  set user(MeBuilder? user) => _$this._user = user;

  AuthTokenDataBuilder() {
    AuthTokenData._defaults(this);
  }

  AuthTokenDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _token = $v.token;
      _tokenType = $v.tokenType;
      _scope = $v.scope;
      _expiresAt = $v.expiresAt;
      _isNewUser = $v.isNewUser;
      _user = $v.user.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthTokenData other) {
    _$v = other as _$AuthTokenData;
  }

  @override
  void update(void Function(AuthTokenDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthTokenData build() => _build();

  _$AuthTokenData _build() {
    _$AuthTokenData _$result;
    try {
      _$result = _$v ??
          _$AuthTokenData._(
            token: BuiltValueNullFieldError.checkNotNull(
                token, r'AuthTokenData', 'token'),
            tokenType: BuiltValueNullFieldError.checkNotNull(
                tokenType, r'AuthTokenData', 'tokenType'),
            scope: BuiltValueNullFieldError.checkNotNull(
                scope, r'AuthTokenData', 'scope'),
            expiresAt: BuiltValueNullFieldError.checkNotNull(
                expiresAt, r'AuthTokenData', 'expiresAt'),
            isNewUser: BuiltValueNullFieldError.checkNotNull(
                isNewUser, r'AuthTokenData', 'isNewUser'),
            user: user.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        user.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AuthTokenData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

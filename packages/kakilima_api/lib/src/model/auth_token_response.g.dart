// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_token_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AuthTokenResponse extends AuthTokenResponse {
  @override
  final AuthTokenData data;

  factory _$AuthTokenResponse(
          [void Function(AuthTokenResponseBuilder)? updates]) =>
      (AuthTokenResponseBuilder()..update(updates))._build();

  _$AuthTokenResponse._({required this.data}) : super._();
  @override
  AuthTokenResponse rebuild(void Function(AuthTokenResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthTokenResponseBuilder toBuilder() =>
      AuthTokenResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthTokenResponse && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthTokenResponse')
          ..add('data', data))
        .toString();
  }
}

class AuthTokenResponseBuilder
    implements Builder<AuthTokenResponse, AuthTokenResponseBuilder> {
  _$AuthTokenResponse? _$v;

  AuthTokenDataBuilder? _data;
  AuthTokenDataBuilder get data => _$this._data ??= AuthTokenDataBuilder();
  set data(AuthTokenDataBuilder? data) => _$this._data = data;

  AuthTokenResponseBuilder() {
    AuthTokenResponse._defaults(this);
  }

  AuthTokenResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthTokenResponse other) {
    _$v = other as _$AuthTokenResponse;
  }

  @override
  void update(void Function(AuthTokenResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthTokenResponse build() => _build();

  _$AuthTokenResponse _build() {
    _$AuthTokenResponse _$result;
    try {
      _$result = _$v ??
          _$AuthTokenResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AuthTokenResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

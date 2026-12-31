// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logout_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LogoutBody extends LogoutBody {
  @override
  final String? fcmToken;

  factory _$LogoutBody([void Function(LogoutBodyBuilder)? updates]) =>
      (LogoutBodyBuilder()..update(updates))._build();

  _$LogoutBody._({this.fcmToken}) : super._();
  @override
  LogoutBody rebuild(void Function(LogoutBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LogoutBodyBuilder toBuilder() => LogoutBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LogoutBody && fcmToken == other.fcmToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fcmToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LogoutBody')
          ..add('fcmToken', fcmToken))
        .toString();
  }
}

class LogoutBodyBuilder implements Builder<LogoutBody, LogoutBodyBuilder> {
  _$LogoutBody? _$v;

  String? _fcmToken;
  String? get fcmToken => _$this._fcmToken;
  set fcmToken(String? fcmToken) => _$this._fcmToken = fcmToken;

  LogoutBodyBuilder() {
    LogoutBody._defaults(this);
  }

  LogoutBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fcmToken = $v.fcmToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LogoutBody other) {
    _$v = other as _$LogoutBody;
  }

  @override
  void update(void Function(LogoutBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LogoutBody build() => _build();

  _$LogoutBody _build() {
    final _$result = _$v ??
        _$LogoutBody._(
          fcmToken: fcmToken,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

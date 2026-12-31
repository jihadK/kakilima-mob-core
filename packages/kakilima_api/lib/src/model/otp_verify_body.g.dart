// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_verify_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OtpVerifyBody extends OtpVerifyBody {
  @override
  final String phone;
  @override
  final String code;
  @override
  final String? deviceName;
  @override
  final AppId app;

  factory _$OtpVerifyBody([void Function(OtpVerifyBodyBuilder)? updates]) =>
      (OtpVerifyBodyBuilder()..update(updates))._build();

  _$OtpVerifyBody._(
      {required this.phone,
      required this.code,
      this.deviceName,
      required this.app})
      : super._();
  @override
  OtpVerifyBody rebuild(void Function(OtpVerifyBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OtpVerifyBodyBuilder toBuilder() => OtpVerifyBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OtpVerifyBody &&
        phone == other.phone &&
        code == other.code &&
        deviceName == other.deviceName &&
        app == other.app;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, deviceName.hashCode);
    _$hash = $jc(_$hash, app.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OtpVerifyBody')
          ..add('phone', phone)
          ..add('code', code)
          ..add('deviceName', deviceName)
          ..add('app', app))
        .toString();
  }
}

class OtpVerifyBodyBuilder
    implements Builder<OtpVerifyBody, OtpVerifyBodyBuilder> {
  _$OtpVerifyBody? _$v;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _deviceName;
  String? get deviceName => _$this._deviceName;
  set deviceName(String? deviceName) => _$this._deviceName = deviceName;

  AppId? _app;
  AppId? get app => _$this._app;
  set app(AppId? app) => _$this._app = app;

  OtpVerifyBodyBuilder() {
    OtpVerifyBody._defaults(this);
  }

  OtpVerifyBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _phone = $v.phone;
      _code = $v.code;
      _deviceName = $v.deviceName;
      _app = $v.app;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OtpVerifyBody other) {
    _$v = other as _$OtpVerifyBody;
  }

  @override
  void update(void Function(OtpVerifyBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OtpVerifyBody build() => _build();

  _$OtpVerifyBody _build() {
    final _$result = _$v ??
        _$OtpVerifyBody._(
          phone: BuiltValueNullFieldError.checkNotNull(
              phone, r'OtpVerifyBody', 'phone'),
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'OtpVerifyBody', 'code'),
          deviceName: deviceName,
          app: BuiltValueNullFieldError.checkNotNull(
              app, r'OtpVerifyBody', 'app'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

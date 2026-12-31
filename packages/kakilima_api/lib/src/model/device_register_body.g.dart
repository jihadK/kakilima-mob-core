// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_register_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeviceRegisterBody extends DeviceRegisterBody {
  @override
  final String fcmToken;
  @override
  final DevicePlatform platform;
  @override
  final AppId app;
  @override
  final String appVersion;
  @override
  final String? deviceName;

  factory _$DeviceRegisterBody(
          [void Function(DeviceRegisterBodyBuilder)? updates]) =>
      (DeviceRegisterBodyBuilder()..update(updates))._build();

  _$DeviceRegisterBody._(
      {required this.fcmToken,
      required this.platform,
      required this.app,
      required this.appVersion,
      this.deviceName})
      : super._();
  @override
  DeviceRegisterBody rebuild(
          void Function(DeviceRegisterBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DeviceRegisterBodyBuilder toBuilder() =>
      DeviceRegisterBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeviceRegisterBody &&
        fcmToken == other.fcmToken &&
        platform == other.platform &&
        app == other.app &&
        appVersion == other.appVersion &&
        deviceName == other.deviceName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fcmToken.hashCode);
    _$hash = $jc(_$hash, platform.hashCode);
    _$hash = $jc(_$hash, app.hashCode);
    _$hash = $jc(_$hash, appVersion.hashCode);
    _$hash = $jc(_$hash, deviceName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DeviceRegisterBody')
          ..add('fcmToken', fcmToken)
          ..add('platform', platform)
          ..add('app', app)
          ..add('appVersion', appVersion)
          ..add('deviceName', deviceName))
        .toString();
  }
}

class DeviceRegisterBodyBuilder
    implements Builder<DeviceRegisterBody, DeviceRegisterBodyBuilder> {
  _$DeviceRegisterBody? _$v;

  String? _fcmToken;
  String? get fcmToken => _$this._fcmToken;
  set fcmToken(String? fcmToken) => _$this._fcmToken = fcmToken;

  DevicePlatform? _platform;
  DevicePlatform? get platform => _$this._platform;
  set platform(DevicePlatform? platform) => _$this._platform = platform;

  AppId? _app;
  AppId? get app => _$this._app;
  set app(AppId? app) => _$this._app = app;

  String? _appVersion;
  String? get appVersion => _$this._appVersion;
  set appVersion(String? appVersion) => _$this._appVersion = appVersion;

  String? _deviceName;
  String? get deviceName => _$this._deviceName;
  set deviceName(String? deviceName) => _$this._deviceName = deviceName;

  DeviceRegisterBodyBuilder() {
    DeviceRegisterBody._defaults(this);
  }

  DeviceRegisterBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fcmToken = $v.fcmToken;
      _platform = $v.platform;
      _app = $v.app;
      _appVersion = $v.appVersion;
      _deviceName = $v.deviceName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeviceRegisterBody other) {
    _$v = other as _$DeviceRegisterBody;
  }

  @override
  void update(void Function(DeviceRegisterBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeviceRegisterBody build() => _build();

  _$DeviceRegisterBody _build() {
    final _$result = _$v ??
        _$DeviceRegisterBody._(
          fcmToken: BuiltValueNullFieldError.checkNotNull(
              fcmToken, r'DeviceRegisterBody', 'fcmToken'),
          platform: BuiltValueNullFieldError.checkNotNull(
              platform, r'DeviceRegisterBody', 'platform'),
          app: BuiltValueNullFieldError.checkNotNull(
              app, r'DeviceRegisterBody', 'app'),
          appVersion: BuiltValueNullFieldError.checkNotNull(
              appVersion, r'DeviceRegisterBody', 'appVersion'),
          deviceName: deviceName,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_info.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AppInfo extends AppInfo {
  @override
  final String minVersion;
  @override
  final String latestVersion;
  @override
  final String playStoreUrl;
  @override
  final String otherAppStoreUrl;
  @override
  final String? supportWhatsapp;

  factory _$AppInfo([void Function(AppInfoBuilder)? updates]) =>
      (AppInfoBuilder()..update(updates))._build();

  _$AppInfo._(
      {required this.minVersion,
      required this.latestVersion,
      required this.playStoreUrl,
      required this.otherAppStoreUrl,
      this.supportWhatsapp})
      : super._();
  @override
  AppInfo rebuild(void Function(AppInfoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AppInfoBuilder toBuilder() => AppInfoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AppInfo &&
        minVersion == other.minVersion &&
        latestVersion == other.latestVersion &&
        playStoreUrl == other.playStoreUrl &&
        otherAppStoreUrl == other.otherAppStoreUrl &&
        supportWhatsapp == other.supportWhatsapp;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, minVersion.hashCode);
    _$hash = $jc(_$hash, latestVersion.hashCode);
    _$hash = $jc(_$hash, playStoreUrl.hashCode);
    _$hash = $jc(_$hash, otherAppStoreUrl.hashCode);
    _$hash = $jc(_$hash, supportWhatsapp.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AppInfo')
          ..add('minVersion', minVersion)
          ..add('latestVersion', latestVersion)
          ..add('playStoreUrl', playStoreUrl)
          ..add('otherAppStoreUrl', otherAppStoreUrl)
          ..add('supportWhatsapp', supportWhatsapp))
        .toString();
  }
}

class AppInfoBuilder implements Builder<AppInfo, AppInfoBuilder> {
  _$AppInfo? _$v;

  String? _minVersion;
  String? get minVersion => _$this._minVersion;
  set minVersion(String? minVersion) => _$this._minVersion = minVersion;

  String? _latestVersion;
  String? get latestVersion => _$this._latestVersion;
  set latestVersion(String? latestVersion) =>
      _$this._latestVersion = latestVersion;

  String? _playStoreUrl;
  String? get playStoreUrl => _$this._playStoreUrl;
  set playStoreUrl(String? playStoreUrl) => _$this._playStoreUrl = playStoreUrl;

  String? _otherAppStoreUrl;
  String? get otherAppStoreUrl => _$this._otherAppStoreUrl;
  set otherAppStoreUrl(String? otherAppStoreUrl) =>
      _$this._otherAppStoreUrl = otherAppStoreUrl;

  String? _supportWhatsapp;
  String? get supportWhatsapp => _$this._supportWhatsapp;
  set supportWhatsapp(String? supportWhatsapp) =>
      _$this._supportWhatsapp = supportWhatsapp;

  AppInfoBuilder() {
    AppInfo._defaults(this);
  }

  AppInfoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _minVersion = $v.minVersion;
      _latestVersion = $v.latestVersion;
      _playStoreUrl = $v.playStoreUrl;
      _otherAppStoreUrl = $v.otherAppStoreUrl;
      _supportWhatsapp = $v.supportWhatsapp;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AppInfo other) {
    _$v = other as _$AppInfo;
  }

  @override
  void update(void Function(AppInfoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AppInfo build() => _build();

  _$AppInfo _build() {
    final _$result = _$v ??
        _$AppInfo._(
          minVersion: BuiltValueNullFieldError.checkNotNull(
              minVersion, r'AppInfo', 'minVersion'),
          latestVersion: BuiltValueNullFieldError.checkNotNull(
              latestVersion, r'AppInfo', 'latestVersion'),
          playStoreUrl: BuiltValueNullFieldError.checkNotNull(
              playStoreUrl, r'AppInfo', 'playStoreUrl'),
          otherAppStoreUrl: BuiltValueNullFieldError.checkNotNull(
              otherAppStoreUrl, r'AppInfo', 'otherAppStoreUrl'),
          supportWhatsapp: supportWhatsapp,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

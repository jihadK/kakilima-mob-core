// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_config.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AppConfig extends AppConfig {
  @override
  final BuiltMap<String, ParamValue> params;
  @override
  final AppInfo app;
  @override
  final DateTime serverTime;
  @override
  final DateTime updatedAt;
  @override
  final BuiltList<TimezoneInfo> timezones;

  factory _$AppConfig([void Function(AppConfigBuilder)? updates]) =>
      (AppConfigBuilder()..update(updates))._build();

  _$AppConfig._(
      {required this.params,
      required this.app,
      required this.serverTime,
      required this.updatedAt,
      required this.timezones})
      : super._();
  @override
  AppConfig rebuild(void Function(AppConfigBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AppConfigBuilder toBuilder() => AppConfigBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AppConfig &&
        params == other.params &&
        app == other.app &&
        serverTime == other.serverTime &&
        updatedAt == other.updatedAt &&
        timezones == other.timezones;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, params.hashCode);
    _$hash = $jc(_$hash, app.hashCode);
    _$hash = $jc(_$hash, serverTime.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, timezones.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AppConfig')
          ..add('params', params)
          ..add('app', app)
          ..add('serverTime', serverTime)
          ..add('updatedAt', updatedAt)
          ..add('timezones', timezones))
        .toString();
  }
}

class AppConfigBuilder implements Builder<AppConfig, AppConfigBuilder> {
  _$AppConfig? _$v;

  MapBuilder<String, ParamValue>? _params;
  MapBuilder<String, ParamValue> get params =>
      _$this._params ??= MapBuilder<String, ParamValue>();
  set params(MapBuilder<String, ParamValue>? params) => _$this._params = params;

  AppInfoBuilder? _app;
  AppInfoBuilder get app => _$this._app ??= AppInfoBuilder();
  set app(AppInfoBuilder? app) => _$this._app = app;

  DateTime? _serverTime;
  DateTime? get serverTime => _$this._serverTime;
  set serverTime(DateTime? serverTime) => _$this._serverTime = serverTime;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  ListBuilder<TimezoneInfo>? _timezones;
  ListBuilder<TimezoneInfo> get timezones =>
      _$this._timezones ??= ListBuilder<TimezoneInfo>();
  set timezones(ListBuilder<TimezoneInfo>? timezones) =>
      _$this._timezones = timezones;

  AppConfigBuilder() {
    AppConfig._defaults(this);
  }

  AppConfigBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _params = $v.params.toBuilder();
      _app = $v.app.toBuilder();
      _serverTime = $v.serverTime;
      _updatedAt = $v.updatedAt;
      _timezones = $v.timezones.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AppConfig other) {
    _$v = other as _$AppConfig;
  }

  @override
  void update(void Function(AppConfigBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AppConfig build() => _build();

  _$AppConfig _build() {
    _$AppConfig _$result;
    try {
      _$result = _$v ??
          _$AppConfig._(
            params: params.build(),
            app: app.build(),
            serverTime: BuiltValueNullFieldError.checkNotNull(
                serverTime, r'AppConfig', 'serverTime'),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
                updatedAt, r'AppConfig', 'updatedAt'),
            timezones: timezones.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'params';
        params.build();
        _$failedField = 'app';
        app.build();

        _$failedField = 'timezones';
        timezones.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AppConfig', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

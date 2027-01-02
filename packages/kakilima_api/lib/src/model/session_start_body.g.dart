// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_start_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionStartBody extends SessionStartBody {
  @override
  final num lat;
  @override
  final num lng;
  @override
  final int? accuracyM;
  @override
  final String? deviceName;

  factory _$SessionStartBody(
          [void Function(SessionStartBodyBuilder)? updates]) =>
      (SessionStartBodyBuilder()..update(updates))._build();

  _$SessionStartBody._(
      {required this.lat, required this.lng, this.accuracyM, this.deviceName})
      : super._();
  @override
  SessionStartBody rebuild(void Function(SessionStartBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionStartBodyBuilder toBuilder() =>
      SessionStartBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionStartBody &&
        lat == other.lat &&
        lng == other.lng &&
        accuracyM == other.accuracyM &&
        deviceName == other.deviceName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, accuracyM.hashCode);
    _$hash = $jc(_$hash, deviceName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionStartBody')
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('accuracyM', accuracyM)
          ..add('deviceName', deviceName))
        .toString();
  }
}

class SessionStartBodyBuilder
    implements Builder<SessionStartBody, SessionStartBodyBuilder> {
  _$SessionStartBody? _$v;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  int? _accuracyM;
  int? get accuracyM => _$this._accuracyM;
  set accuracyM(int? accuracyM) => _$this._accuracyM = accuracyM;

  String? _deviceName;
  String? get deviceName => _$this._deviceName;
  set deviceName(String? deviceName) => _$this._deviceName = deviceName;

  SessionStartBodyBuilder() {
    SessionStartBody._defaults(this);
  }

  SessionStartBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _lat = $v.lat;
      _lng = $v.lng;
      _accuracyM = $v.accuracyM;
      _deviceName = $v.deviceName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionStartBody other) {
    _$v = other as _$SessionStartBody;
  }

  @override
  void update(void Function(SessionStartBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionStartBody build() => _build();

  _$SessionStartBody _build() {
    final _$result = _$v ??
        _$SessionStartBody._(
          lat: BuiltValueNullFieldError.checkNotNull(
              lat, r'SessionStartBody', 'lat'),
          lng: BuiltValueNullFieldError.checkNotNull(
              lng, r'SessionStartBody', 'lng'),
          accuracyM: accuracyM,
          deviceName: deviceName,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

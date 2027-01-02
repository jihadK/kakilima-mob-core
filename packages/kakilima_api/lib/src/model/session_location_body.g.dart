// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_location_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionLocationBody extends SessionLocationBody {
  @override
  final num lat;
  @override
  final num lng;
  @override
  final int? accuracyM;
  @override
  final DateTime? recordedAt;
  @override
  final LocationTrigger trigger;

  factory _$SessionLocationBody(
          [void Function(SessionLocationBodyBuilder)? updates]) =>
      (SessionLocationBodyBuilder()..update(updates))._build();

  _$SessionLocationBody._(
      {required this.lat,
      required this.lng,
      this.accuracyM,
      this.recordedAt,
      required this.trigger})
      : super._();
  @override
  SessionLocationBody rebuild(
          void Function(SessionLocationBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionLocationBodyBuilder toBuilder() =>
      SessionLocationBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionLocationBody &&
        lat == other.lat &&
        lng == other.lng &&
        accuracyM == other.accuracyM &&
        recordedAt == other.recordedAt &&
        trigger == other.trigger;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, accuracyM.hashCode);
    _$hash = $jc(_$hash, recordedAt.hashCode);
    _$hash = $jc(_$hash, trigger.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionLocationBody')
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('accuracyM', accuracyM)
          ..add('recordedAt', recordedAt)
          ..add('trigger', trigger))
        .toString();
  }
}

class SessionLocationBodyBuilder
    implements Builder<SessionLocationBody, SessionLocationBodyBuilder> {
  _$SessionLocationBody? _$v;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  int? _accuracyM;
  int? get accuracyM => _$this._accuracyM;
  set accuracyM(int? accuracyM) => _$this._accuracyM = accuracyM;

  DateTime? _recordedAt;
  DateTime? get recordedAt => _$this._recordedAt;
  set recordedAt(DateTime? recordedAt) => _$this._recordedAt = recordedAt;

  LocationTrigger? _trigger;
  LocationTrigger? get trigger => _$this._trigger;
  set trigger(LocationTrigger? trigger) => _$this._trigger = trigger;

  SessionLocationBodyBuilder() {
    SessionLocationBody._defaults(this);
  }

  SessionLocationBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _lat = $v.lat;
      _lng = $v.lng;
      _accuracyM = $v.accuracyM;
      _recordedAt = $v.recordedAt;
      _trigger = $v.trigger;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionLocationBody other) {
    _$v = other as _$SessionLocationBody;
  }

  @override
  void update(void Function(SessionLocationBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionLocationBody build() => _build();

  _$SessionLocationBody _build() {
    final _$result = _$v ??
        _$SessionLocationBody._(
          lat: BuiltValueNullFieldError.checkNotNull(
              lat, r'SessionLocationBody', 'lat'),
          lng: BuiltValueNullFieldError.checkNotNull(
              lng, r'SessionLocationBody', 'lng'),
          accuracyM: accuracyM,
          recordedAt: recordedAt,
          trigger: BuiltValueNullFieldError.checkNotNull(
              trigger, r'SessionLocationBody', 'trigger'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

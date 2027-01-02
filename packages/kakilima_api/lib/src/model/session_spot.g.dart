// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_spot.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionSpot extends SessionSpot {
  @override
  final int id;
  @override
  final String name;
  @override
  final String? landmark;
  @override
  final num lat;
  @override
  final num lng;

  factory _$SessionSpot([void Function(SessionSpotBuilder)? updates]) =>
      (SessionSpotBuilder()..update(updates))._build();

  _$SessionSpot._(
      {required this.id,
      required this.name,
      this.landmark,
      required this.lat,
      required this.lng})
      : super._();
  @override
  SessionSpot rebuild(void Function(SessionSpotBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionSpotBuilder toBuilder() => SessionSpotBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionSpot &&
        id == other.id &&
        name == other.name &&
        landmark == other.landmark &&
        lat == other.lat &&
        lng == other.lng;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, landmark.hashCode);
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionSpot')
          ..add('id', id)
          ..add('name', name)
          ..add('landmark', landmark)
          ..add('lat', lat)
          ..add('lng', lng))
        .toString();
  }
}

class SessionSpotBuilder implements Builder<SessionSpot, SessionSpotBuilder> {
  _$SessionSpot? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _landmark;
  String? get landmark => _$this._landmark;
  set landmark(String? landmark) => _$this._landmark = landmark;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  SessionSpotBuilder() {
    SessionSpot._defaults(this);
  }

  SessionSpotBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _landmark = $v.landmark;
      _lat = $v.lat;
      _lng = $v.lng;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionSpot other) {
    _$v = other as _$SessionSpot;
  }

  @override
  void update(void Function(SessionSpotBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionSpot build() => _build();

  _$SessionSpot _build() {
    final _$result = _$v ??
        _$SessionSpot._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'SessionSpot', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'SessionSpot', 'name'),
          landmark: landmark,
          lat:
              BuiltValueNullFieldError.checkNotNull(lat, r'SessionSpot', 'lat'),
          lng:
              BuiltValueNullFieldError.checkNotNull(lng, r'SessionSpot', 'lng'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

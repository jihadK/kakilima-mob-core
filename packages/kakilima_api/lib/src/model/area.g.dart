// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Area extends Area {
  @override
  final int id;
  @override
  final String code;
  @override
  final AreaLevel level;
  @override
  final String name;
  @override
  final String label;
  @override
  final num lat;
  @override
  final num lng;
  @override
  final TimezoneId timezone;

  factory _$Area([void Function(AreaBuilder)? updates]) =>
      (AreaBuilder()..update(updates))._build();

  _$Area._(
      {required this.id,
      required this.code,
      required this.level,
      required this.name,
      required this.label,
      required this.lat,
      required this.lng,
      required this.timezone})
      : super._();
  @override
  Area rebuild(void Function(AreaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AreaBuilder toBuilder() => AreaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Area &&
        id == other.id &&
        code == other.code &&
        level == other.level &&
        name == other.name &&
        label == other.label &&
        lat == other.lat &&
        lng == other.lng &&
        timezone == other.timezone;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, level.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Area')
          ..add('id', id)
          ..add('code', code)
          ..add('level', level)
          ..add('name', name)
          ..add('label', label)
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('timezone', timezone))
        .toString();
  }
}

class AreaBuilder implements Builder<Area, AreaBuilder> {
  _$Area? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  AreaLevel? _level;
  AreaLevel? get level => _$this._level;
  set level(AreaLevel? level) => _$this._level = level;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  TimezoneId? _timezone;
  TimezoneId? get timezone => _$this._timezone;
  set timezone(TimezoneId? timezone) => _$this._timezone = timezone;

  AreaBuilder() {
    Area._defaults(this);
  }

  AreaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _code = $v.code;
      _level = $v.level;
      _name = $v.name;
      _label = $v.label;
      _lat = $v.lat;
      _lng = $v.lng;
      _timezone = $v.timezone;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Area other) {
    _$v = other as _$Area;
  }

  @override
  void update(void Function(AreaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Area build() => _build();

  _$Area _build() {
    final _$result = _$v ??
        _$Area._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'Area', 'id'),
          code: BuiltValueNullFieldError.checkNotNull(code, r'Area', 'code'),
          level: BuiltValueNullFieldError.checkNotNull(level, r'Area', 'level'),
          name: BuiltValueNullFieldError.checkNotNull(name, r'Area', 'name'),
          label: BuiltValueNullFieldError.checkNotNull(label, r'Area', 'label'),
          lat: BuiltValueNullFieldError.checkNotNull(lat, r'Area', 'lat'),
          lng: BuiltValueNullFieldError.checkNotNull(lng, r'Area', 'lng'),
          timezone: BuiltValueNullFieldError.checkNotNull(
              timezone, r'Area', 'timezone'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

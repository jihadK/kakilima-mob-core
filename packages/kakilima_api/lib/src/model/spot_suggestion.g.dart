// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_suggestion.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SpotSuggestion extends SpotSuggestion {
  @override
  final String name;
  @override
  final String? areaCode;
  @override
  final String? areaLabel;
  @override
  final num lat;
  @override
  final num lng;

  factory _$SpotSuggestion([void Function(SpotSuggestionBuilder)? updates]) =>
      (SpotSuggestionBuilder()..update(updates))._build();

  _$SpotSuggestion._(
      {required this.name,
      this.areaCode,
      this.areaLabel,
      required this.lat,
      required this.lng})
      : super._();
  @override
  SpotSuggestion rebuild(void Function(SpotSuggestionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SpotSuggestionBuilder toBuilder() => SpotSuggestionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SpotSuggestion &&
        name == other.name &&
        areaCode == other.areaCode &&
        areaLabel == other.areaLabel &&
        lat == other.lat &&
        lng == other.lng;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, areaCode.hashCode);
    _$hash = $jc(_$hash, areaLabel.hashCode);
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SpotSuggestion')
          ..add('name', name)
          ..add('areaCode', areaCode)
          ..add('areaLabel', areaLabel)
          ..add('lat', lat)
          ..add('lng', lng))
        .toString();
  }
}

class SpotSuggestionBuilder
    implements Builder<SpotSuggestion, SpotSuggestionBuilder> {
  _$SpotSuggestion? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _areaCode;
  String? get areaCode => _$this._areaCode;
  set areaCode(String? areaCode) => _$this._areaCode = areaCode;

  String? _areaLabel;
  String? get areaLabel => _$this._areaLabel;
  set areaLabel(String? areaLabel) => _$this._areaLabel = areaLabel;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  SpotSuggestionBuilder() {
    SpotSuggestion._defaults(this);
  }

  SpotSuggestionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _areaCode = $v.areaCode;
      _areaLabel = $v.areaLabel;
      _lat = $v.lat;
      _lng = $v.lng;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SpotSuggestion other) {
    _$v = other as _$SpotSuggestion;
  }

  @override
  void update(void Function(SpotSuggestionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SpotSuggestion build() => _build();

  _$SpotSuggestion _build() {
    final _$result = _$v ??
        _$SpotSuggestion._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'SpotSuggestion', 'name'),
          areaCode: areaCode,
          areaLabel: areaLabel,
          lat: BuiltValueNullFieldError.checkNotNull(
              lat, r'SpotSuggestion', 'lat'),
          lng: BuiltValueNullFieldError.checkNotNull(
              lng, r'SpotSuggestion', 'lng'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

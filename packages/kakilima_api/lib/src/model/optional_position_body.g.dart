// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'optional_position_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OptionalPositionBody extends OptionalPositionBody {
  @override
  final num? lat;
  @override
  final num? lng;
  @override
  final int? accuracyM;

  factory _$OptionalPositionBody(
          [void Function(OptionalPositionBodyBuilder)? updates]) =>
      (OptionalPositionBodyBuilder()..update(updates))._build();

  _$OptionalPositionBody._({this.lat, this.lng, this.accuracyM}) : super._();
  @override
  OptionalPositionBody rebuild(
          void Function(OptionalPositionBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OptionalPositionBodyBuilder toBuilder() =>
      OptionalPositionBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OptionalPositionBody &&
        lat == other.lat &&
        lng == other.lng &&
        accuracyM == other.accuracyM;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, accuracyM.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OptionalPositionBody')
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('accuracyM', accuracyM))
        .toString();
  }
}

class OptionalPositionBodyBuilder
    implements Builder<OptionalPositionBody, OptionalPositionBodyBuilder> {
  _$OptionalPositionBody? _$v;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  int? _accuracyM;
  int? get accuracyM => _$this._accuracyM;
  set accuracyM(int? accuracyM) => _$this._accuracyM = accuracyM;

  OptionalPositionBodyBuilder() {
    OptionalPositionBody._defaults(this);
  }

  OptionalPositionBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _lat = $v.lat;
      _lng = $v.lng;
      _accuracyM = $v.accuracyM;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OptionalPositionBody other) {
    _$v = other as _$OptionalPositionBody;
  }

  @override
  void update(void Function(OptionalPositionBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OptionalPositionBody build() => _build();

  _$OptionalPositionBody _build() {
    final _$result = _$v ??
        _$OptionalPositionBody._(
          lat: lat,
          lng: lng,
          accuracyM: accuracyM,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

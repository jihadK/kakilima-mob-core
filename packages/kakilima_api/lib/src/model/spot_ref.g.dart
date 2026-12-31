// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_ref.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SpotRef extends SpotRef {
  @override
  final int id;
  @override
  final String name;
  @override
  final String? landmark;
  @override
  final String? areaLabel;

  factory _$SpotRef([void Function(SpotRefBuilder)? updates]) =>
      (SpotRefBuilder()..update(updates))._build();

  _$SpotRef._(
      {required this.id, required this.name, this.landmark, this.areaLabel})
      : super._();
  @override
  SpotRef rebuild(void Function(SpotRefBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SpotRefBuilder toBuilder() => SpotRefBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SpotRef &&
        id == other.id &&
        name == other.name &&
        landmark == other.landmark &&
        areaLabel == other.areaLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, landmark.hashCode);
    _$hash = $jc(_$hash, areaLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SpotRef')
          ..add('id', id)
          ..add('name', name)
          ..add('landmark', landmark)
          ..add('areaLabel', areaLabel))
        .toString();
  }
}

class SpotRefBuilder implements Builder<SpotRef, SpotRefBuilder> {
  _$SpotRef? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _landmark;
  String? get landmark => _$this._landmark;
  set landmark(String? landmark) => _$this._landmark = landmark;

  String? _areaLabel;
  String? get areaLabel => _$this._areaLabel;
  set areaLabel(String? areaLabel) => _$this._areaLabel = areaLabel;

  SpotRefBuilder() {
    SpotRef._defaults(this);
  }

  SpotRefBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _landmark = $v.landmark;
      _areaLabel = $v.areaLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SpotRef other) {
    _$v = other as _$SpotRef;
  }

  @override
  void update(void Function(SpotRefBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SpotRef build() => _build();

  _$SpotRef _build() {
    final _$result = _$v ??
        _$SpotRef._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'SpotRef', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(name, r'SpotRef', 'name'),
          landmark: landmark,
          areaLabel: areaLabel,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

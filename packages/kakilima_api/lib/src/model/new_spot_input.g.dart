// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_spot_input.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$NewSpotInput extends NewSpotInput {
  @override
  final String? name;
  @override
  final String? landmark;

  factory _$NewSpotInput([void Function(NewSpotInputBuilder)? updates]) =>
      (NewSpotInputBuilder()..update(updates))._build();

  _$NewSpotInput._({this.name, this.landmark}) : super._();
  @override
  NewSpotInput rebuild(void Function(NewSpotInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  NewSpotInputBuilder toBuilder() => NewSpotInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is NewSpotInput &&
        name == other.name &&
        landmark == other.landmark;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, landmark.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'NewSpotInput')
          ..add('name', name)
          ..add('landmark', landmark))
        .toString();
  }
}

class NewSpotInputBuilder
    implements Builder<NewSpotInput, NewSpotInputBuilder> {
  _$NewSpotInput? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _landmark;
  String? get landmark => _$this._landmark;
  set landmark(String? landmark) => _$this._landmark = landmark;

  NewSpotInputBuilder() {
    NewSpotInput._defaults(this);
  }

  NewSpotInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _landmark = $v.landmark;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(NewSpotInput other) {
    _$v = other as _$NewSpotInput;
  }

  @override
  void update(void Function(NewSpotInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  NewSpotInput build() => _build();

  _$NewSpotInput _build() {
    final _$result = _$v ??
        _$NewSpotInput._(
          name: name,
          landmark: landmark,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

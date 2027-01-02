// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_auto_removed.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SpotAutoRemoved extends SpotAutoRemoved {
  @override
  final int id;
  @override
  final String name;

  factory _$SpotAutoRemoved([void Function(SpotAutoRemovedBuilder)? updates]) =>
      (SpotAutoRemovedBuilder()..update(updates))._build();

  _$SpotAutoRemoved._({required this.id, required this.name}) : super._();
  @override
  SpotAutoRemoved rebuild(void Function(SpotAutoRemovedBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SpotAutoRemovedBuilder toBuilder() => SpotAutoRemovedBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SpotAutoRemoved && id == other.id && name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SpotAutoRemoved')
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class SpotAutoRemovedBuilder
    implements Builder<SpotAutoRemoved, SpotAutoRemovedBuilder> {
  _$SpotAutoRemoved? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  SpotAutoRemovedBuilder() {
    SpotAutoRemoved._defaults(this);
  }

  SpotAutoRemovedBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SpotAutoRemoved other) {
    _$v = other as _$SpotAutoRemoved;
  }

  @override
  void update(void Function(SpotAutoRemovedBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SpotAutoRemoved build() => _build();

  _$SpotAutoRemoved _build() {
    final _$result = _$v ??
        _$SpotAutoRemoved._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'SpotAutoRemoved', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'SpotAutoRemoved', 'name'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

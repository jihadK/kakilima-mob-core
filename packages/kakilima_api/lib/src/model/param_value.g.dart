// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'param_value.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ParamValue extends ParamValue {
  @override
  final OneOf oneOf;

  factory _$ParamValue([void Function(ParamValueBuilder)? updates]) =>
      (ParamValueBuilder()..update(updates))._build();

  _$ParamValue._({required this.oneOf}) : super._();
  @override
  ParamValue rebuild(void Function(ParamValueBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ParamValueBuilder toBuilder() => ParamValueBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ParamValue && oneOf == other.oneOf;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, oneOf.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ParamValue')..add('oneOf', oneOf))
        .toString();
  }
}

class ParamValueBuilder implements Builder<ParamValue, ParamValueBuilder> {
  _$ParamValue? _$v;

  OneOf? _oneOf;
  OneOf? get oneOf => _$this._oneOf;
  set oneOf(OneOf? oneOf) => _$this._oneOf = oneOf;

  ParamValueBuilder() {
    ParamValue._defaults(this);
  }

  ParamValueBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _oneOf = $v.oneOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ParamValue other) {
    _$v = other as _$ParamValue;
  }

  @override
  void update(void Function(ParamValueBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ParamValue build() => _build();

  _$ParamValue _build() {
    final _$result = _$v ??
        _$ParamValue._(
          oneOf: BuiltValueNullFieldError.checkNotNull(
              oneOf, r'ParamValue', 'oneOf'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

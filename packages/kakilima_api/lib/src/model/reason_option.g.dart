// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reason_option.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReasonOption extends ReasonOption {
  @override
  final String code;
  @override
  final String label;

  factory _$ReasonOption([void Function(ReasonOptionBuilder)? updates]) =>
      (ReasonOptionBuilder()..update(updates))._build();

  _$ReasonOption._({required this.code, required this.label}) : super._();
  @override
  ReasonOption rebuild(void Function(ReasonOptionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReasonOptionBuilder toBuilder() => ReasonOptionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReasonOption && code == other.code && label == other.label;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReasonOption')
          ..add('code', code)
          ..add('label', label))
        .toString();
  }
}

class ReasonOptionBuilder
    implements Builder<ReasonOption, ReasonOptionBuilder> {
  _$ReasonOption? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  ReasonOptionBuilder() {
    ReasonOption._defaults(this);
  }

  ReasonOptionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _label = $v.label;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReasonOption other) {
    _$v = other as _$ReasonOption;
  }

  @override
  void update(void Function(ReasonOptionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReasonOption build() => _build();

  _$ReasonOption _build() {
    final _$result = _$v ??
        _$ReasonOption._(
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'ReasonOption', 'code'),
          label: BuiltValueNullFieldError.checkNotNull(
              label, r'ReasonOption', 'label'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

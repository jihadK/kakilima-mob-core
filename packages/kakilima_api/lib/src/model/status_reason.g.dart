// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'status_reason.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StatusReason extends StatusReason {
  @override
  final String code;
  @override
  final String label;
  @override
  final String? note;

  factory _$StatusReason([void Function(StatusReasonBuilder)? updates]) =>
      (StatusReasonBuilder()..update(updates))._build();

  _$StatusReason._({required this.code, required this.label, this.note})
      : super._();
  @override
  StatusReason rebuild(void Function(StatusReasonBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StatusReasonBuilder toBuilder() => StatusReasonBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StatusReason &&
        code == other.code &&
        label == other.label &&
        note == other.note;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StatusReason')
          ..add('code', code)
          ..add('label', label)
          ..add('note', note))
        .toString();
  }
}

class StatusReasonBuilder
    implements Builder<StatusReason, StatusReasonBuilder> {
  _$StatusReason? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  StatusReasonBuilder() {
    StatusReason._defaults(this);
  }

  StatusReasonBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _label = $v.label;
      _note = $v.note;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StatusReason other) {
    _$v = other as _$StatusReason;
  }

  @override
  void update(void Function(StatusReasonBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StatusReason build() => _build();

  _$StatusReason _build() {
    final _$result = _$v ??
        _$StatusReason._(
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'StatusReason', 'code'),
          label: BuiltValueNullFieldError.checkNotNull(
              label, r'StatusReason', 'label'),
          note: note,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

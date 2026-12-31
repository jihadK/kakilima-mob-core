// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_today.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ScheduleToday extends ScheduleToday {
  @override
  final String label;
  @override
  final bool isNow;

  factory _$ScheduleToday([void Function(ScheduleTodayBuilder)? updates]) =>
      (ScheduleTodayBuilder()..update(updates))._build();

  _$ScheduleToday._({required this.label, required this.isNow}) : super._();
  @override
  ScheduleToday rebuild(void Function(ScheduleTodayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ScheduleTodayBuilder toBuilder() => ScheduleTodayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ScheduleToday &&
        label == other.label &&
        isNow == other.isNow;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, isNow.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ScheduleToday')
          ..add('label', label)
          ..add('isNow', isNow))
        .toString();
  }
}

class ScheduleTodayBuilder
    implements Builder<ScheduleToday, ScheduleTodayBuilder> {
  _$ScheduleToday? _$v;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  bool? _isNow;
  bool? get isNow => _$this._isNow;
  set isNow(bool? isNow) => _$this._isNow = isNow;

  ScheduleTodayBuilder() {
    ScheduleToday._defaults(this);
  }

  ScheduleTodayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _label = $v.label;
      _isNow = $v.isNow;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ScheduleToday other) {
    _$v = other as _$ScheduleToday;
  }

  @override
  void update(void Function(ScheduleTodayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ScheduleToday build() => _build();

  _$ScheduleToday _build() {
    final _$result = _$v ??
        _$ScheduleToday._(
          label: BuiltValueNullFieldError.checkNotNull(
              label, r'ScheduleToday', 'label'),
          isNow: BuiltValueNullFieldError.checkNotNull(
              isNow, r'ScheduleToday', 'isNow'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

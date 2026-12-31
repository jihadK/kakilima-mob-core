// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_time_value.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DayTimeValue extends DayTimeValue {
  @override
  final int daysBefore;
  @override
  final String time;

  factory _$DayTimeValue([void Function(DayTimeValueBuilder)? updates]) =>
      (DayTimeValueBuilder()..update(updates))._build();

  _$DayTimeValue._({required this.daysBefore, required this.time}) : super._();
  @override
  DayTimeValue rebuild(void Function(DayTimeValueBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DayTimeValueBuilder toBuilder() => DayTimeValueBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DayTimeValue &&
        daysBefore == other.daysBefore &&
        time == other.time;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, daysBefore.hashCode);
    _$hash = $jc(_$hash, time.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DayTimeValue')
          ..add('daysBefore', daysBefore)
          ..add('time', time))
        .toString();
  }
}

class DayTimeValueBuilder
    implements Builder<DayTimeValue, DayTimeValueBuilder> {
  _$DayTimeValue? _$v;

  int? _daysBefore;
  int? get daysBefore => _$this._daysBefore;
  set daysBefore(int? daysBefore) => _$this._daysBefore = daysBefore;

  String? _time;
  String? get time => _$this._time;
  set time(String? time) => _$this._time = time;

  DayTimeValueBuilder() {
    DayTimeValue._defaults(this);
  }

  DayTimeValueBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _daysBefore = $v.daysBefore;
      _time = $v.time;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DayTimeValue other) {
    _$v = other as _$DayTimeValue;
  }

  @override
  void update(void Function(DayTimeValueBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DayTimeValue build() => _build();

  _$DayTimeValue _build() {
    final _$result = _$v ??
        _$DayTimeValue._(
          daysBefore: BuiltValueNullFieldError.checkNotNull(
              daysBefore, r'DayTimeValue', 'daysBefore'),
          time: BuiltValueNullFieldError.checkNotNull(
              time, r'DayTimeValue', 'time'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

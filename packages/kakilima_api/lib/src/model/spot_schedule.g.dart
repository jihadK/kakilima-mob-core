// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_schedule.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SpotSchedule extends SpotSchedule {
  @override
  final BuiltList<int> days;
  @override
  final String daysLabel;
  @override
  final String start;
  @override
  final String end;
  @override
  final String hoursLabel;
  @override
  final bool crossesMidnight;

  factory _$SpotSchedule([void Function(SpotScheduleBuilder)? updates]) =>
      (SpotScheduleBuilder()..update(updates))._build();

  _$SpotSchedule._(
      {required this.days,
      required this.daysLabel,
      required this.start,
      required this.end,
      required this.hoursLabel,
      required this.crossesMidnight})
      : super._();
  @override
  SpotSchedule rebuild(void Function(SpotScheduleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SpotScheduleBuilder toBuilder() => SpotScheduleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SpotSchedule &&
        days == other.days &&
        daysLabel == other.daysLabel &&
        start == other.start &&
        end == other.end &&
        hoursLabel == other.hoursLabel &&
        crossesMidnight == other.crossesMidnight;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, days.hashCode);
    _$hash = $jc(_$hash, daysLabel.hashCode);
    _$hash = $jc(_$hash, start.hashCode);
    _$hash = $jc(_$hash, end.hashCode);
    _$hash = $jc(_$hash, hoursLabel.hashCode);
    _$hash = $jc(_$hash, crossesMidnight.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SpotSchedule')
          ..add('days', days)
          ..add('daysLabel', daysLabel)
          ..add('start', start)
          ..add('end', end)
          ..add('hoursLabel', hoursLabel)
          ..add('crossesMidnight', crossesMidnight))
        .toString();
  }
}

class SpotScheduleBuilder
    implements Builder<SpotSchedule, SpotScheduleBuilder> {
  _$SpotSchedule? _$v;

  ListBuilder<int>? _days;
  ListBuilder<int> get days => _$this._days ??= ListBuilder<int>();
  set days(ListBuilder<int>? days) => _$this._days = days;

  String? _daysLabel;
  String? get daysLabel => _$this._daysLabel;
  set daysLabel(String? daysLabel) => _$this._daysLabel = daysLabel;

  String? _start;
  String? get start => _$this._start;
  set start(String? start) => _$this._start = start;

  String? _end;
  String? get end => _$this._end;
  set end(String? end) => _$this._end = end;

  String? _hoursLabel;
  String? get hoursLabel => _$this._hoursLabel;
  set hoursLabel(String? hoursLabel) => _$this._hoursLabel = hoursLabel;

  bool? _crossesMidnight;
  bool? get crossesMidnight => _$this._crossesMidnight;
  set crossesMidnight(bool? crossesMidnight) =>
      _$this._crossesMidnight = crossesMidnight;

  SpotScheduleBuilder() {
    SpotSchedule._defaults(this);
  }

  SpotScheduleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _days = $v.days.toBuilder();
      _daysLabel = $v.daysLabel;
      _start = $v.start;
      _end = $v.end;
      _hoursLabel = $v.hoursLabel;
      _crossesMidnight = $v.crossesMidnight;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SpotSchedule other) {
    _$v = other as _$SpotSchedule;
  }

  @override
  void update(void Function(SpotScheduleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SpotSchedule build() => _build();

  _$SpotSchedule _build() {
    _$SpotSchedule _$result;
    try {
      _$result = _$v ??
          _$SpotSchedule._(
            days: days.build(),
            daysLabel: BuiltValueNullFieldError.checkNotNull(
                daysLabel, r'SpotSchedule', 'daysLabel'),
            start: BuiltValueNullFieldError.checkNotNull(
                start, r'SpotSchedule', 'start'),
            end: BuiltValueNullFieldError.checkNotNull(
                end, r'SpotSchedule', 'end'),
            hoursLabel: BuiltValueNullFieldError.checkNotNull(
                hoursLabel, r'SpotSchedule', 'hoursLabel'),
            crossesMidnight: BuiltValueNullFieldError.checkNotNull(
                crossesMidnight, r'SpotSchedule', 'crossesMidnight'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'days';
        days.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SpotSchedule', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_spot_schedule.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OwnSpotSchedule extends OwnSpotSchedule {
  @override
  final BuiltList<int> days;
  @override
  final String daysLabel;
  @override
  final String start;
  @override
  final String end;
  @override
  final bool crossesMidnight;

  factory _$OwnSpotSchedule([void Function(OwnSpotScheduleBuilder)? updates]) =>
      (OwnSpotScheduleBuilder()..update(updates))._build();

  _$OwnSpotSchedule._(
      {required this.days,
      required this.daysLabel,
      required this.start,
      required this.end,
      required this.crossesMidnight})
      : super._();
  @override
  OwnSpotSchedule rebuild(void Function(OwnSpotScheduleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OwnSpotScheduleBuilder toBuilder() => OwnSpotScheduleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OwnSpotSchedule &&
        days == other.days &&
        daysLabel == other.daysLabel &&
        start == other.start &&
        end == other.end &&
        crossesMidnight == other.crossesMidnight;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, days.hashCode);
    _$hash = $jc(_$hash, daysLabel.hashCode);
    _$hash = $jc(_$hash, start.hashCode);
    _$hash = $jc(_$hash, end.hashCode);
    _$hash = $jc(_$hash, crossesMidnight.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OwnSpotSchedule')
          ..add('days', days)
          ..add('daysLabel', daysLabel)
          ..add('start', start)
          ..add('end', end)
          ..add('crossesMidnight', crossesMidnight))
        .toString();
  }
}

class OwnSpotScheduleBuilder
    implements Builder<OwnSpotSchedule, OwnSpotScheduleBuilder> {
  _$OwnSpotSchedule? _$v;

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

  bool? _crossesMidnight;
  bool? get crossesMidnight => _$this._crossesMidnight;
  set crossesMidnight(bool? crossesMidnight) =>
      _$this._crossesMidnight = crossesMidnight;

  OwnSpotScheduleBuilder() {
    OwnSpotSchedule._defaults(this);
  }

  OwnSpotScheduleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _days = $v.days.toBuilder();
      _daysLabel = $v.daysLabel;
      _start = $v.start;
      _end = $v.end;
      _crossesMidnight = $v.crossesMidnight;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OwnSpotSchedule other) {
    _$v = other as _$OwnSpotSchedule;
  }

  @override
  void update(void Function(OwnSpotScheduleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OwnSpotSchedule build() => _build();

  _$OwnSpotSchedule _build() {
    _$OwnSpotSchedule _$result;
    try {
      _$result = _$v ??
          _$OwnSpotSchedule._(
            days: days.build(),
            daysLabel: BuiltValueNullFieldError.checkNotNull(
                daysLabel, r'OwnSpotSchedule', 'daysLabel'),
            start: BuiltValueNullFieldError.checkNotNull(
                start, r'OwnSpotSchedule', 'start'),
            end: BuiltValueNullFieldError.checkNotNull(
                end, r'OwnSpotSchedule', 'end'),
            crossesMidnight: BuiltValueNullFieldError.checkNotNull(
                crossesMidnight, r'OwnSpotSchedule', 'crossesMidnight'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'days';
        days.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'OwnSpotSchedule', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

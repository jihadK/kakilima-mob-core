// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_warning.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ScheduleWarning extends ScheduleWarning {
  @override
  final int day;
  @override
  final String dayLabel;
  @override
  final int otherSpotId;
  @override
  final String otherSpotName;
  @override
  final String start;
  @override
  final String end;
  @override
  final String message;

  factory _$ScheduleWarning([void Function(ScheduleWarningBuilder)? updates]) =>
      (ScheduleWarningBuilder()..update(updates))._build();

  _$ScheduleWarning._(
      {required this.day,
      required this.dayLabel,
      required this.otherSpotId,
      required this.otherSpotName,
      required this.start,
      required this.end,
      required this.message})
      : super._();
  @override
  ScheduleWarning rebuild(void Function(ScheduleWarningBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ScheduleWarningBuilder toBuilder() => ScheduleWarningBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ScheduleWarning &&
        day == other.day &&
        dayLabel == other.dayLabel &&
        otherSpotId == other.otherSpotId &&
        otherSpotName == other.otherSpotName &&
        start == other.start &&
        end == other.end &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, day.hashCode);
    _$hash = $jc(_$hash, dayLabel.hashCode);
    _$hash = $jc(_$hash, otherSpotId.hashCode);
    _$hash = $jc(_$hash, otherSpotName.hashCode);
    _$hash = $jc(_$hash, start.hashCode);
    _$hash = $jc(_$hash, end.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ScheduleWarning')
          ..add('day', day)
          ..add('dayLabel', dayLabel)
          ..add('otherSpotId', otherSpotId)
          ..add('otherSpotName', otherSpotName)
          ..add('start', start)
          ..add('end', end)
          ..add('message', message))
        .toString();
  }
}

class ScheduleWarningBuilder
    implements Builder<ScheduleWarning, ScheduleWarningBuilder> {
  _$ScheduleWarning? _$v;

  int? _day;
  int? get day => _$this._day;
  set day(int? day) => _$this._day = day;

  String? _dayLabel;
  String? get dayLabel => _$this._dayLabel;
  set dayLabel(String? dayLabel) => _$this._dayLabel = dayLabel;

  int? _otherSpotId;
  int? get otherSpotId => _$this._otherSpotId;
  set otherSpotId(int? otherSpotId) => _$this._otherSpotId = otherSpotId;

  String? _otherSpotName;
  String? get otherSpotName => _$this._otherSpotName;
  set otherSpotName(String? otherSpotName) =>
      _$this._otherSpotName = otherSpotName;

  String? _start;
  String? get start => _$this._start;
  set start(String? start) => _$this._start = start;

  String? _end;
  String? get end => _$this._end;
  set end(String? end) => _$this._end = end;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  ScheduleWarningBuilder() {
    ScheduleWarning._defaults(this);
  }

  ScheduleWarningBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _day = $v.day;
      _dayLabel = $v.dayLabel;
      _otherSpotId = $v.otherSpotId;
      _otherSpotName = $v.otherSpotName;
      _start = $v.start;
      _end = $v.end;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ScheduleWarning other) {
    _$v = other as _$ScheduleWarning;
  }

  @override
  void update(void Function(ScheduleWarningBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ScheduleWarning build() => _build();

  _$ScheduleWarning _build() {
    final _$result = _$v ??
        _$ScheduleWarning._(
          day: BuiltValueNullFieldError.checkNotNull(
              day, r'ScheduleWarning', 'day'),
          dayLabel: BuiltValueNullFieldError.checkNotNull(
              dayLabel, r'ScheduleWarning', 'dayLabel'),
          otherSpotId: BuiltValueNullFieldError.checkNotNull(
              otherSpotId, r'ScheduleWarning', 'otherSpotId'),
          otherSpotName: BuiltValueNullFieldError.checkNotNull(
              otherSpotName, r'ScheduleWarning', 'otherSpotName'),
          start: BuiltValueNullFieldError.checkNotNull(
              start, r'ScheduleWarning', 'start'),
          end: BuiltValueNullFieldError.checkNotNull(
              end, r'ScheduleWarning', 'end'),
          message: BuiltValueNullFieldError.checkNotNull(
              message, r'ScheduleWarning', 'message'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

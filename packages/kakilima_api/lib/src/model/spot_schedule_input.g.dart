// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_schedule_input.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SpotScheduleInput extends SpotScheduleInput {
  @override
  final BuiltList<int> days;
  @override
  final String start;
  @override
  final String end;

  factory _$SpotScheduleInput(
          [void Function(SpotScheduleInputBuilder)? updates]) =>
      (SpotScheduleInputBuilder()..update(updates))._build();

  _$SpotScheduleInput._(
      {required this.days, required this.start, required this.end})
      : super._();
  @override
  SpotScheduleInput rebuild(void Function(SpotScheduleInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SpotScheduleInputBuilder toBuilder() =>
      SpotScheduleInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SpotScheduleInput &&
        days == other.days &&
        start == other.start &&
        end == other.end;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, days.hashCode);
    _$hash = $jc(_$hash, start.hashCode);
    _$hash = $jc(_$hash, end.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SpotScheduleInput')
          ..add('days', days)
          ..add('start', start)
          ..add('end', end))
        .toString();
  }
}

class SpotScheduleInputBuilder
    implements Builder<SpotScheduleInput, SpotScheduleInputBuilder> {
  _$SpotScheduleInput? _$v;

  ListBuilder<int>? _days;
  ListBuilder<int> get days => _$this._days ??= ListBuilder<int>();
  set days(ListBuilder<int>? days) => _$this._days = days;

  String? _start;
  String? get start => _$this._start;
  set start(String? start) => _$this._start = start;

  String? _end;
  String? get end => _$this._end;
  set end(String? end) => _$this._end = end;

  SpotScheduleInputBuilder() {
    SpotScheduleInput._defaults(this);
  }

  SpotScheduleInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _days = $v.days.toBuilder();
      _start = $v.start;
      _end = $v.end;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SpotScheduleInput other) {
    _$v = other as _$SpotScheduleInput;
  }

  @override
  void update(void Function(SpotScheduleInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SpotScheduleInput build() => _build();

  _$SpotScheduleInput _build() {
    _$SpotScheduleInput _$result;
    try {
      _$result = _$v ??
          _$SpotScheduleInput._(
            days: days.build(),
            start: BuiltValueNullFieldError.checkNotNull(
                start, r'SpotScheduleInput', 'start'),
            end: BuiltValueNullFieldError.checkNotNull(
                end, r'SpotScheduleInput', 'end'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'days';
        days.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SpotScheduleInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

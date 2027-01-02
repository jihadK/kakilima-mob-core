// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_schedules_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SpotSchedulesBody extends SpotSchedulesBody {
  @override
  final BuiltList<SpotScheduleInput> schedules;
  @override
  final DateTime? updatedAt;

  factory _$SpotSchedulesBody(
          [void Function(SpotSchedulesBodyBuilder)? updates]) =>
      (SpotSchedulesBodyBuilder()..update(updates))._build();

  _$SpotSchedulesBody._({required this.schedules, this.updatedAt}) : super._();
  @override
  SpotSchedulesBody rebuild(void Function(SpotSchedulesBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SpotSchedulesBodyBuilder toBuilder() =>
      SpotSchedulesBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SpotSchedulesBody &&
        schedules == other.schedules &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, schedules.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SpotSchedulesBody')
          ..add('schedules', schedules)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class SpotSchedulesBodyBuilder
    implements Builder<SpotSchedulesBody, SpotSchedulesBodyBuilder> {
  _$SpotSchedulesBody? _$v;

  ListBuilder<SpotScheduleInput>? _schedules;
  ListBuilder<SpotScheduleInput> get schedules =>
      _$this._schedules ??= ListBuilder<SpotScheduleInput>();
  set schedules(ListBuilder<SpotScheduleInput>? schedules) =>
      _$this._schedules = schedules;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  SpotSchedulesBodyBuilder() {
    SpotSchedulesBody._defaults(this);
  }

  SpotSchedulesBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _schedules = $v.schedules.toBuilder();
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SpotSchedulesBody other) {
    _$v = other as _$SpotSchedulesBody;
  }

  @override
  void update(void Function(SpotSchedulesBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SpotSchedulesBody build() => _build();

  _$SpotSchedulesBody _build() {
    _$SpotSchedulesBody _$result;
    try {
      _$result = _$v ??
          _$SpotSchedulesBody._(
            schedules: schedules.build(),
            updatedAt: updatedAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'schedules';
        schedules.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SpotSchedulesBody', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

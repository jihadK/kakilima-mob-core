// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_schedules_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SpotSchedulesResult extends SpotSchedulesResult {
  @override
  final OwnSpot spot;
  @override
  final BuiltList<ScheduleWarning> warnings;

  factory _$SpotSchedulesResult(
          [void Function(SpotSchedulesResultBuilder)? updates]) =>
      (SpotSchedulesResultBuilder()..update(updates))._build();

  _$SpotSchedulesResult._({required this.spot, required this.warnings})
      : super._();
  @override
  SpotSchedulesResult rebuild(
          void Function(SpotSchedulesResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SpotSchedulesResultBuilder toBuilder() =>
      SpotSchedulesResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SpotSchedulesResult &&
        spot == other.spot &&
        warnings == other.warnings;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, spot.hashCode);
    _$hash = $jc(_$hash, warnings.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SpotSchedulesResult')
          ..add('spot', spot)
          ..add('warnings', warnings))
        .toString();
  }
}

class SpotSchedulesResultBuilder
    implements Builder<SpotSchedulesResult, SpotSchedulesResultBuilder> {
  _$SpotSchedulesResult? _$v;

  OwnSpotBuilder? _spot;
  OwnSpotBuilder get spot => _$this._spot ??= OwnSpotBuilder();
  set spot(OwnSpotBuilder? spot) => _$this._spot = spot;

  ListBuilder<ScheduleWarning>? _warnings;
  ListBuilder<ScheduleWarning> get warnings =>
      _$this._warnings ??= ListBuilder<ScheduleWarning>();
  set warnings(ListBuilder<ScheduleWarning>? warnings) =>
      _$this._warnings = warnings;

  SpotSchedulesResultBuilder() {
    SpotSchedulesResult._defaults(this);
  }

  SpotSchedulesResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _spot = $v.spot.toBuilder();
      _warnings = $v.warnings.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SpotSchedulesResult other) {
    _$v = other as _$SpotSchedulesResult;
  }

  @override
  void update(void Function(SpotSchedulesResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SpotSchedulesResult build() => _build();

  _$SpotSchedulesResult _build() {
    _$SpotSchedulesResult _$result;
    try {
      _$result = _$v ??
          _$SpotSchedulesResult._(
            spot: spot.build(),
            warnings: warnings.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'spot';
        spot.build();
        _$failedField = 'warnings';
        warnings.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SpotSchedulesResult', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

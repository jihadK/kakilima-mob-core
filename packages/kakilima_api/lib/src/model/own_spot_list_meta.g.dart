// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_spot_list_meta.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OwnSpotListMeta extends OwnSpotListMeta {
  @override
  final int count;
  @override
  final int max;
  @override
  final SpotAutoRemoved? replaceCandidate;
  @override
  final TimezoneId timezone;
  @override
  final TimezoneLabel timezoneLabel;

  factory _$OwnSpotListMeta([void Function(OwnSpotListMetaBuilder)? updates]) =>
      (OwnSpotListMetaBuilder()..update(updates))._build();

  _$OwnSpotListMeta._(
      {required this.count,
      required this.max,
      this.replaceCandidate,
      required this.timezone,
      required this.timezoneLabel})
      : super._();
  @override
  OwnSpotListMeta rebuild(void Function(OwnSpotListMetaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OwnSpotListMetaBuilder toBuilder() => OwnSpotListMetaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OwnSpotListMeta &&
        count == other.count &&
        max == other.max &&
        replaceCandidate == other.replaceCandidate &&
        timezone == other.timezone &&
        timezoneLabel == other.timezoneLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, max.hashCode);
    _$hash = $jc(_$hash, replaceCandidate.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, timezoneLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OwnSpotListMeta')
          ..add('count', count)
          ..add('max', max)
          ..add('replaceCandidate', replaceCandidate)
          ..add('timezone', timezone)
          ..add('timezoneLabel', timezoneLabel))
        .toString();
  }
}

class OwnSpotListMetaBuilder
    implements Builder<OwnSpotListMeta, OwnSpotListMetaBuilder> {
  _$OwnSpotListMeta? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  int? _max;
  int? get max => _$this._max;
  set max(int? max) => _$this._max = max;

  SpotAutoRemovedBuilder? _replaceCandidate;
  SpotAutoRemovedBuilder get replaceCandidate =>
      _$this._replaceCandidate ??= SpotAutoRemovedBuilder();
  set replaceCandidate(SpotAutoRemovedBuilder? replaceCandidate) =>
      _$this._replaceCandidate = replaceCandidate;

  TimezoneId? _timezone;
  TimezoneId? get timezone => _$this._timezone;
  set timezone(TimezoneId? timezone) => _$this._timezone = timezone;

  TimezoneLabel? _timezoneLabel;
  TimezoneLabel? get timezoneLabel => _$this._timezoneLabel;
  set timezoneLabel(TimezoneLabel? timezoneLabel) =>
      _$this._timezoneLabel = timezoneLabel;

  OwnSpotListMetaBuilder() {
    OwnSpotListMeta._defaults(this);
  }

  OwnSpotListMetaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _max = $v.max;
      _replaceCandidate = $v.replaceCandidate?.toBuilder();
      _timezone = $v.timezone;
      _timezoneLabel = $v.timezoneLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OwnSpotListMeta other) {
    _$v = other as _$OwnSpotListMeta;
  }

  @override
  void update(void Function(OwnSpotListMetaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OwnSpotListMeta build() => _build();

  _$OwnSpotListMeta _build() {
    _$OwnSpotListMeta _$result;
    try {
      _$result = _$v ??
          _$OwnSpotListMeta._(
            count: BuiltValueNullFieldError.checkNotNull(
                count, r'OwnSpotListMeta', 'count'),
            max: BuiltValueNullFieldError.checkNotNull(
                max, r'OwnSpotListMeta', 'max'),
            replaceCandidate: _replaceCandidate?.build(),
            timezone: BuiltValueNullFieldError.checkNotNull(
                timezone, r'OwnSpotListMeta', 'timezone'),
            timezoneLabel: BuiltValueNullFieldError.checkNotNull(
                timezoneLabel, r'OwnSpotListMeta', 'timezoneLabel'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'replaceCandidate';
        _replaceCandidate?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'OwnSpotListMeta', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_product_list_meta.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OwnProductListMeta extends OwnProductListMeta {
  @override
  final int count;
  @override
  final int available;
  @override
  final int unavailable;
  @override
  final int hiddenByAdmin;
  @override
  final int withoutPhoto;
  @override
  final int max;
  @override
  final TimezoneId timezone;
  @override
  final TimezoneLabel timezoneLabel;

  factory _$OwnProductListMeta(
          [void Function(OwnProductListMetaBuilder)? updates]) =>
      (OwnProductListMetaBuilder()..update(updates))._build();

  _$OwnProductListMeta._(
      {required this.count,
      required this.available,
      required this.unavailable,
      required this.hiddenByAdmin,
      required this.withoutPhoto,
      required this.max,
      required this.timezone,
      required this.timezoneLabel})
      : super._();
  @override
  OwnProductListMeta rebuild(
          void Function(OwnProductListMetaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OwnProductListMetaBuilder toBuilder() =>
      OwnProductListMetaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OwnProductListMeta &&
        count == other.count &&
        available == other.available &&
        unavailable == other.unavailable &&
        hiddenByAdmin == other.hiddenByAdmin &&
        withoutPhoto == other.withoutPhoto &&
        max == other.max &&
        timezone == other.timezone &&
        timezoneLabel == other.timezoneLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, available.hashCode);
    _$hash = $jc(_$hash, unavailable.hashCode);
    _$hash = $jc(_$hash, hiddenByAdmin.hashCode);
    _$hash = $jc(_$hash, withoutPhoto.hashCode);
    _$hash = $jc(_$hash, max.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, timezoneLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OwnProductListMeta')
          ..add('count', count)
          ..add('available', available)
          ..add('unavailable', unavailable)
          ..add('hiddenByAdmin', hiddenByAdmin)
          ..add('withoutPhoto', withoutPhoto)
          ..add('max', max)
          ..add('timezone', timezone)
          ..add('timezoneLabel', timezoneLabel))
        .toString();
  }
}

class OwnProductListMetaBuilder
    implements Builder<OwnProductListMeta, OwnProductListMetaBuilder> {
  _$OwnProductListMeta? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  int? _available;
  int? get available => _$this._available;
  set available(int? available) => _$this._available = available;

  int? _unavailable;
  int? get unavailable => _$this._unavailable;
  set unavailable(int? unavailable) => _$this._unavailable = unavailable;

  int? _hiddenByAdmin;
  int? get hiddenByAdmin => _$this._hiddenByAdmin;
  set hiddenByAdmin(int? hiddenByAdmin) =>
      _$this._hiddenByAdmin = hiddenByAdmin;

  int? _withoutPhoto;
  int? get withoutPhoto => _$this._withoutPhoto;
  set withoutPhoto(int? withoutPhoto) => _$this._withoutPhoto = withoutPhoto;

  int? _max;
  int? get max => _$this._max;
  set max(int? max) => _$this._max = max;

  TimezoneId? _timezone;
  TimezoneId? get timezone => _$this._timezone;
  set timezone(TimezoneId? timezone) => _$this._timezone = timezone;

  TimezoneLabel? _timezoneLabel;
  TimezoneLabel? get timezoneLabel => _$this._timezoneLabel;
  set timezoneLabel(TimezoneLabel? timezoneLabel) =>
      _$this._timezoneLabel = timezoneLabel;

  OwnProductListMetaBuilder() {
    OwnProductListMeta._defaults(this);
  }

  OwnProductListMetaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _available = $v.available;
      _unavailable = $v.unavailable;
      _hiddenByAdmin = $v.hiddenByAdmin;
      _withoutPhoto = $v.withoutPhoto;
      _max = $v.max;
      _timezone = $v.timezone;
      _timezoneLabel = $v.timezoneLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OwnProductListMeta other) {
    _$v = other as _$OwnProductListMeta;
  }

  @override
  void update(void Function(OwnProductListMetaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OwnProductListMeta build() => _build();

  _$OwnProductListMeta _build() {
    final _$result = _$v ??
        _$OwnProductListMeta._(
          count: BuiltValueNullFieldError.checkNotNull(
              count, r'OwnProductListMeta', 'count'),
          available: BuiltValueNullFieldError.checkNotNull(
              available, r'OwnProductListMeta', 'available'),
          unavailable: BuiltValueNullFieldError.checkNotNull(
              unavailable, r'OwnProductListMeta', 'unavailable'),
          hiddenByAdmin: BuiltValueNullFieldError.checkNotNull(
              hiddenByAdmin, r'OwnProductListMeta', 'hiddenByAdmin'),
          withoutPhoto: BuiltValueNullFieldError.checkNotNull(
              withoutPhoto, r'OwnProductListMeta', 'withoutPhoto'),
          max: BuiltValueNullFieldError.checkNotNull(
              max, r'OwnProductListMeta', 'max'),
          timezone: BuiltValueNullFieldError.checkNotNull(
              timezone, r'OwnProductListMeta', 'timezone'),
          timezoneLabel: BuiltValueNullFieldError.checkNotNull(
              timezoneLabel, r'OwnProductListMeta', 'timezoneLabel'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

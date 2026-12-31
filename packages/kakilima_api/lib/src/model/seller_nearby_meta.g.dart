// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_nearby_meta.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerNearbyMeta extends SellerNearbyMeta {
  @override
  final LatLng center;
  @override
  final num radiusKm;
  @override
  final num radiusMaxKm;
  @override
  final int count;
  @override
  final int limit;
  @override
  final bool hasMore;
  @override
  final int refreshAfterS;
  @override
  final DateTime serverTime;

  factory _$SellerNearbyMeta(
          [void Function(SellerNearbyMetaBuilder)? updates]) =>
      (SellerNearbyMetaBuilder()..update(updates))._build();

  _$SellerNearbyMeta._(
      {required this.center,
      required this.radiusKm,
      required this.radiusMaxKm,
      required this.count,
      required this.limit,
      required this.hasMore,
      required this.refreshAfterS,
      required this.serverTime})
      : super._();
  @override
  SellerNearbyMeta rebuild(void Function(SellerNearbyMetaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerNearbyMetaBuilder toBuilder() =>
      SellerNearbyMetaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerNearbyMeta &&
        center == other.center &&
        radiusKm == other.radiusKm &&
        radiusMaxKm == other.radiusMaxKm &&
        count == other.count &&
        limit == other.limit &&
        hasMore == other.hasMore &&
        refreshAfterS == other.refreshAfterS &&
        serverTime == other.serverTime;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, center.hashCode);
    _$hash = $jc(_$hash, radiusKm.hashCode);
    _$hash = $jc(_$hash, radiusMaxKm.hashCode);
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, limit.hashCode);
    _$hash = $jc(_$hash, hasMore.hashCode);
    _$hash = $jc(_$hash, refreshAfterS.hashCode);
    _$hash = $jc(_$hash, serverTime.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerNearbyMeta')
          ..add('center', center)
          ..add('radiusKm', radiusKm)
          ..add('radiusMaxKm', radiusMaxKm)
          ..add('count', count)
          ..add('limit', limit)
          ..add('hasMore', hasMore)
          ..add('refreshAfterS', refreshAfterS)
          ..add('serverTime', serverTime))
        .toString();
  }
}

class SellerNearbyMetaBuilder
    implements Builder<SellerNearbyMeta, SellerNearbyMetaBuilder> {
  _$SellerNearbyMeta? _$v;

  LatLngBuilder? _center;
  LatLngBuilder get center => _$this._center ??= LatLngBuilder();
  set center(LatLngBuilder? center) => _$this._center = center;

  num? _radiusKm;
  num? get radiusKm => _$this._radiusKm;
  set radiusKm(num? radiusKm) => _$this._radiusKm = radiusKm;

  num? _radiusMaxKm;
  num? get radiusMaxKm => _$this._radiusMaxKm;
  set radiusMaxKm(num? radiusMaxKm) => _$this._radiusMaxKm = radiusMaxKm;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  int? _limit;
  int? get limit => _$this._limit;
  set limit(int? limit) => _$this._limit = limit;

  bool? _hasMore;
  bool? get hasMore => _$this._hasMore;
  set hasMore(bool? hasMore) => _$this._hasMore = hasMore;

  int? _refreshAfterS;
  int? get refreshAfterS => _$this._refreshAfterS;
  set refreshAfterS(int? refreshAfterS) =>
      _$this._refreshAfterS = refreshAfterS;

  DateTime? _serverTime;
  DateTime? get serverTime => _$this._serverTime;
  set serverTime(DateTime? serverTime) => _$this._serverTime = serverTime;

  SellerNearbyMetaBuilder() {
    SellerNearbyMeta._defaults(this);
  }

  SellerNearbyMetaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _center = $v.center.toBuilder();
      _radiusKm = $v.radiusKm;
      _radiusMaxKm = $v.radiusMaxKm;
      _count = $v.count;
      _limit = $v.limit;
      _hasMore = $v.hasMore;
      _refreshAfterS = $v.refreshAfterS;
      _serverTime = $v.serverTime;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerNearbyMeta other) {
    _$v = other as _$SellerNearbyMeta;
  }

  @override
  void update(void Function(SellerNearbyMetaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerNearbyMeta build() => _build();

  _$SellerNearbyMeta _build() {
    _$SellerNearbyMeta _$result;
    try {
      _$result = _$v ??
          _$SellerNearbyMeta._(
            center: center.build(),
            radiusKm: BuiltValueNullFieldError.checkNotNull(
                radiusKm, r'SellerNearbyMeta', 'radiusKm'),
            radiusMaxKm: BuiltValueNullFieldError.checkNotNull(
                radiusMaxKm, r'SellerNearbyMeta', 'radiusMaxKm'),
            count: BuiltValueNullFieldError.checkNotNull(
                count, r'SellerNearbyMeta', 'count'),
            limit: BuiltValueNullFieldError.checkNotNull(
                limit, r'SellerNearbyMeta', 'limit'),
            hasMore: BuiltValueNullFieldError.checkNotNull(
                hasMore, r'SellerNearbyMeta', 'hasMore'),
            refreshAfterS: BuiltValueNullFieldError.checkNotNull(
                refreshAfterS, r'SellerNearbyMeta', 'refreshAfterS'),
            serverTime: BuiltValueNullFieldError.checkNotNull(
                serverTime, r'SellerNearbyMeta', 'serverTime'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'center';
        center.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerNearbyMeta', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

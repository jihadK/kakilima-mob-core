// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_delivery.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HomeDelivery extends HomeDelivery {
  @override
  final bool enabled;
  @override
  final int fee;
  @override
  final num radiusKm;
  @override
  final bool radiusIsDefault;

  factory _$HomeDelivery([void Function(HomeDeliveryBuilder)? updates]) =>
      (HomeDeliveryBuilder()..update(updates))._build();

  _$HomeDelivery._(
      {required this.enabled,
      required this.fee,
      required this.radiusKm,
      required this.radiusIsDefault})
      : super._();
  @override
  HomeDelivery rebuild(void Function(HomeDeliveryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HomeDeliveryBuilder toBuilder() => HomeDeliveryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HomeDelivery &&
        enabled == other.enabled &&
        fee == other.fee &&
        radiusKm == other.radiusKm &&
        radiusIsDefault == other.radiusIsDefault;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, fee.hashCode);
    _$hash = $jc(_$hash, radiusKm.hashCode);
    _$hash = $jc(_$hash, radiusIsDefault.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HomeDelivery')
          ..add('enabled', enabled)
          ..add('fee', fee)
          ..add('radiusKm', radiusKm)
          ..add('radiusIsDefault', radiusIsDefault))
        .toString();
  }
}

class HomeDeliveryBuilder
    implements Builder<HomeDelivery, HomeDeliveryBuilder> {
  _$HomeDelivery? _$v;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  int? _fee;
  int? get fee => _$this._fee;
  set fee(int? fee) => _$this._fee = fee;

  num? _radiusKm;
  num? get radiusKm => _$this._radiusKm;
  set radiusKm(num? radiusKm) => _$this._radiusKm = radiusKm;

  bool? _radiusIsDefault;
  bool? get radiusIsDefault => _$this._radiusIsDefault;
  set radiusIsDefault(bool? radiusIsDefault) =>
      _$this._radiusIsDefault = radiusIsDefault;

  HomeDeliveryBuilder() {
    HomeDelivery._defaults(this);
  }

  HomeDeliveryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _enabled = $v.enabled;
      _fee = $v.fee;
      _radiusKm = $v.radiusKm;
      _radiusIsDefault = $v.radiusIsDefault;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HomeDelivery other) {
    _$v = other as _$HomeDelivery;
  }

  @override
  void update(void Function(HomeDeliveryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HomeDelivery build() => _build();

  _$HomeDelivery _build() {
    final _$result = _$v ??
        _$HomeDelivery._(
          enabled: BuiltValueNullFieldError.checkNotNull(
              enabled, r'HomeDelivery', 'enabled'),
          fee: BuiltValueNullFieldError.checkNotNull(
              fee, r'HomeDelivery', 'fee'),
          radiusKm: BuiltValueNullFieldError.checkNotNull(
              radiusKm, r'HomeDelivery', 'radiusKm'),
          radiusIsDefault: BuiltValueNullFieldError.checkNotNull(
              radiusIsDefault, r'HomeDelivery', 'radiusIsDefault'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

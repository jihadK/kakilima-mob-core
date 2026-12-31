// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_delivery.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerDelivery extends SellerDelivery {
  @override
  final bool enabled;
  @override
  final bool availableNow;
  @override
  final int? fee;
  @override
  final num? radiusKm;
  @override
  final bool? availableHere;
  @override
  final String? label;

  factory _$SellerDelivery([void Function(SellerDeliveryBuilder)? updates]) =>
      (SellerDeliveryBuilder()..update(updates))._build();

  _$SellerDelivery._(
      {required this.enabled,
      required this.availableNow,
      this.fee,
      this.radiusKm,
      this.availableHere,
      this.label})
      : super._();
  @override
  SellerDelivery rebuild(void Function(SellerDeliveryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerDeliveryBuilder toBuilder() => SellerDeliveryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerDelivery &&
        enabled == other.enabled &&
        availableNow == other.availableNow &&
        fee == other.fee &&
        radiusKm == other.radiusKm &&
        availableHere == other.availableHere &&
        label == other.label;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, availableNow.hashCode);
    _$hash = $jc(_$hash, fee.hashCode);
    _$hash = $jc(_$hash, radiusKm.hashCode);
    _$hash = $jc(_$hash, availableHere.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerDelivery')
          ..add('enabled', enabled)
          ..add('availableNow', availableNow)
          ..add('fee', fee)
          ..add('radiusKm', radiusKm)
          ..add('availableHere', availableHere)
          ..add('label', label))
        .toString();
  }
}

class SellerDeliveryBuilder
    implements Builder<SellerDelivery, SellerDeliveryBuilder> {
  _$SellerDelivery? _$v;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  bool? _availableNow;
  bool? get availableNow => _$this._availableNow;
  set availableNow(bool? availableNow) => _$this._availableNow = availableNow;

  int? _fee;
  int? get fee => _$this._fee;
  set fee(int? fee) => _$this._fee = fee;

  num? _radiusKm;
  num? get radiusKm => _$this._radiusKm;
  set radiusKm(num? radiusKm) => _$this._radiusKm = radiusKm;

  bool? _availableHere;
  bool? get availableHere => _$this._availableHere;
  set availableHere(bool? availableHere) =>
      _$this._availableHere = availableHere;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  SellerDeliveryBuilder() {
    SellerDelivery._defaults(this);
  }

  SellerDeliveryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _enabled = $v.enabled;
      _availableNow = $v.availableNow;
      _fee = $v.fee;
      _radiusKm = $v.radiusKm;
      _availableHere = $v.availableHere;
      _label = $v.label;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerDelivery other) {
    _$v = other as _$SellerDelivery;
  }

  @override
  void update(void Function(SellerDeliveryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerDelivery build() => _build();

  _$SellerDelivery _build() {
    final _$result = _$v ??
        _$SellerDelivery._(
          enabled: BuiltValueNullFieldError.checkNotNull(
              enabled, r'SellerDelivery', 'enabled'),
          availableNow: BuiltValueNullFieldError.checkNotNull(
              availableNow, r'SellerDelivery', 'availableNow'),
          fee: fee,
          radiusKm: radiusKm,
          availableHere: availableHere,
          label: label,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

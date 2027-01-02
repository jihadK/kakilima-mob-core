// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_settings_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerSettingsPatch extends SellerSettingsPatch {
  @override
  final bool? deliveryEnabled;
  @override
  final int? deliveryFee;
  @override
  final num? deliveryRadiusKm;
  @override
  final bool? showContact;

  factory _$SellerSettingsPatch(
          [void Function(SellerSettingsPatchBuilder)? updates]) =>
      (SellerSettingsPatchBuilder()..update(updates))._build();

  _$SellerSettingsPatch._(
      {this.deliveryEnabled,
      this.deliveryFee,
      this.deliveryRadiusKm,
      this.showContact})
      : super._();
  @override
  SellerSettingsPatch rebuild(
          void Function(SellerSettingsPatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerSettingsPatchBuilder toBuilder() =>
      SellerSettingsPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerSettingsPatch &&
        deliveryEnabled == other.deliveryEnabled &&
        deliveryFee == other.deliveryFee &&
        deliveryRadiusKm == other.deliveryRadiusKm &&
        showContact == other.showContact;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, deliveryEnabled.hashCode);
    _$hash = $jc(_$hash, deliveryFee.hashCode);
    _$hash = $jc(_$hash, deliveryRadiusKm.hashCode);
    _$hash = $jc(_$hash, showContact.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerSettingsPatch')
          ..add('deliveryEnabled', deliveryEnabled)
          ..add('deliveryFee', deliveryFee)
          ..add('deliveryRadiusKm', deliveryRadiusKm)
          ..add('showContact', showContact))
        .toString();
  }
}

class SellerSettingsPatchBuilder
    implements Builder<SellerSettingsPatch, SellerSettingsPatchBuilder> {
  _$SellerSettingsPatch? _$v;

  bool? _deliveryEnabled;
  bool? get deliveryEnabled => _$this._deliveryEnabled;
  set deliveryEnabled(bool? deliveryEnabled) =>
      _$this._deliveryEnabled = deliveryEnabled;

  int? _deliveryFee;
  int? get deliveryFee => _$this._deliveryFee;
  set deliveryFee(int? deliveryFee) => _$this._deliveryFee = deliveryFee;

  num? _deliveryRadiusKm;
  num? get deliveryRadiusKm => _$this._deliveryRadiusKm;
  set deliveryRadiusKm(num? deliveryRadiusKm) =>
      _$this._deliveryRadiusKm = deliveryRadiusKm;

  bool? _showContact;
  bool? get showContact => _$this._showContact;
  set showContact(bool? showContact) => _$this._showContact = showContact;

  SellerSettingsPatchBuilder() {
    SellerSettingsPatch._defaults(this);
  }

  SellerSettingsPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _deliveryEnabled = $v.deliveryEnabled;
      _deliveryFee = $v.deliveryFee;
      _deliveryRadiusKm = $v.deliveryRadiusKm;
      _showContact = $v.showContact;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerSettingsPatch other) {
    _$v = other as _$SellerSettingsPatch;
  }

  @override
  void update(void Function(SellerSettingsPatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerSettingsPatch build() => _build();

  _$SellerSettingsPatch _build() {
    final _$result = _$v ??
        _$SellerSettingsPatch._(
          deliveryEnabled: deliveryEnabled,
          deliveryFee: deliveryFee,
          deliveryRadiusKm: deliveryRadiusKm,
          showContact: showContact,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

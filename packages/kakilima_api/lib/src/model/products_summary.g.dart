// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_summary.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductsSummary extends ProductsSummary {
  @override
  final int available;
  @override
  final int unavailable;
  @override
  final int hiddenByAdmin;
  @override
  final int withoutPhoto;
  @override
  final String label;

  factory _$ProductsSummary([void Function(ProductsSummaryBuilder)? updates]) =>
      (ProductsSummaryBuilder()..update(updates))._build();

  _$ProductsSummary._(
      {required this.available,
      required this.unavailable,
      required this.hiddenByAdmin,
      required this.withoutPhoto,
      required this.label})
      : super._();
  @override
  ProductsSummary rebuild(void Function(ProductsSummaryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductsSummaryBuilder toBuilder() => ProductsSummaryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductsSummary &&
        available == other.available &&
        unavailable == other.unavailable &&
        hiddenByAdmin == other.hiddenByAdmin &&
        withoutPhoto == other.withoutPhoto &&
        label == other.label;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, available.hashCode);
    _$hash = $jc(_$hash, unavailable.hashCode);
    _$hash = $jc(_$hash, hiddenByAdmin.hashCode);
    _$hash = $jc(_$hash, withoutPhoto.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductsSummary')
          ..add('available', available)
          ..add('unavailable', unavailable)
          ..add('hiddenByAdmin', hiddenByAdmin)
          ..add('withoutPhoto', withoutPhoto)
          ..add('label', label))
        .toString();
  }
}

class ProductsSummaryBuilder
    implements Builder<ProductsSummary, ProductsSummaryBuilder> {
  _$ProductsSummary? _$v;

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

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  ProductsSummaryBuilder() {
    ProductsSummary._defaults(this);
  }

  ProductsSummaryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _available = $v.available;
      _unavailable = $v.unavailable;
      _hiddenByAdmin = $v.hiddenByAdmin;
      _withoutPhoto = $v.withoutPhoto;
      _label = $v.label;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductsSummary other) {
    _$v = other as _$ProductsSummary;
  }

  @override
  void update(void Function(ProductsSummaryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductsSummary build() => _build();

  _$ProductsSummary _build() {
    final _$result = _$v ??
        _$ProductsSummary._(
          available: BuiltValueNullFieldError.checkNotNull(
              available, r'ProductsSummary', 'available'),
          unavailable: BuiltValueNullFieldError.checkNotNull(
              unavailable, r'ProductsSummary', 'unavailable'),
          hiddenByAdmin: BuiltValueNullFieldError.checkNotNull(
              hiddenByAdmin, r'ProductsSummary', 'hiddenByAdmin'),
          withoutPhoto: BuiltValueNullFieldError.checkNotNull(
              withoutPhoto, r'ProductsSummary', 'withoutPhoto'),
          label: BuiltValueNullFieldError.checkNotNull(
              label, r'ProductsSummary', 'label'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

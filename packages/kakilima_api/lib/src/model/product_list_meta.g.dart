// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_list_meta.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductListMeta extends ProductListMeta {
  @override
  final int count;
  @override
  final int available;
  @override
  final int unavailable;

  factory _$ProductListMeta([void Function(ProductListMetaBuilder)? updates]) =>
      (ProductListMetaBuilder()..update(updates))._build();

  _$ProductListMeta._(
      {required this.count, required this.available, required this.unavailable})
      : super._();
  @override
  ProductListMeta rebuild(void Function(ProductListMetaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductListMetaBuilder toBuilder() => ProductListMetaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductListMeta &&
        count == other.count &&
        available == other.available &&
        unavailable == other.unavailable;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, available.hashCode);
    _$hash = $jc(_$hash, unavailable.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductListMeta')
          ..add('count', count)
          ..add('available', available)
          ..add('unavailable', unavailable))
        .toString();
  }
}

class ProductListMetaBuilder
    implements Builder<ProductListMeta, ProductListMetaBuilder> {
  _$ProductListMeta? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  int? _available;
  int? get available => _$this._available;
  set available(int? available) => _$this._available = available;

  int? _unavailable;
  int? get unavailable => _$this._unavailable;
  set unavailable(int? unavailable) => _$this._unavailable = unavailable;

  ProductListMetaBuilder() {
    ProductListMeta._defaults(this);
  }

  ProductListMetaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _available = $v.available;
      _unavailable = $v.unavailable;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductListMeta other) {
    _$v = other as _$ProductListMeta;
  }

  @override
  void update(void Function(ProductListMetaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductListMeta build() => _build();

  _$ProductListMeta _build() {
    final _$result = _$v ??
        _$ProductListMeta._(
          count: BuiltValueNullFieldError.checkNotNull(
              count, r'ProductListMeta', 'count'),
          available: BuiltValueNullFieldError.checkNotNull(
              available, r'ProductListMeta', 'available'),
          unavailable: BuiltValueNullFieldError.checkNotNull(
              unavailable, r'ProductListMeta', 'unavailable'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

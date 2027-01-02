// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_availability_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductAvailabilityBody extends ProductAvailabilityBody {
  @override
  final bool isAvailable;

  factory _$ProductAvailabilityBody(
          [void Function(ProductAvailabilityBodyBuilder)? updates]) =>
      (ProductAvailabilityBodyBuilder()..update(updates))._build();

  _$ProductAvailabilityBody._({required this.isAvailable}) : super._();
  @override
  ProductAvailabilityBody rebuild(
          void Function(ProductAvailabilityBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductAvailabilityBodyBuilder toBuilder() =>
      ProductAvailabilityBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductAvailabilityBody && isAvailable == other.isAvailable;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, isAvailable.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductAvailabilityBody')
          ..add('isAvailable', isAvailable))
        .toString();
  }
}

class ProductAvailabilityBodyBuilder
    implements
        Builder<ProductAvailabilityBody, ProductAvailabilityBodyBuilder> {
  _$ProductAvailabilityBody? _$v;

  bool? _isAvailable;
  bool? get isAvailable => _$this._isAvailable;
  set isAvailable(bool? isAvailable) => _$this._isAvailable = isAvailable;

  ProductAvailabilityBodyBuilder() {
    ProductAvailabilityBody._defaults(this);
  }

  ProductAvailabilityBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isAvailable = $v.isAvailable;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductAvailabilityBody other) {
    _$v = other as _$ProductAvailabilityBody;
  }

  @override
  void update(void Function(ProductAvailabilityBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductAvailabilityBody build() => _build();

  _$ProductAvailabilityBody _build() {
    final _$result = _$v ??
        _$ProductAvailabilityBody._(
          isAvailable: BuiltValueNullFieldError.checkNotNull(
              isAvailable, r'ProductAvailabilityBody', 'isAvailable'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_order_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductOrderBody extends ProductOrderBody {
  @override
  final BuiltList<int> ids;

  factory _$ProductOrderBody(
          [void Function(ProductOrderBodyBuilder)? updates]) =>
      (ProductOrderBodyBuilder()..update(updates))._build();

  _$ProductOrderBody._({required this.ids}) : super._();
  @override
  ProductOrderBody rebuild(void Function(ProductOrderBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductOrderBodyBuilder toBuilder() =>
      ProductOrderBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductOrderBody && ids == other.ids;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, ids.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductOrderBody')..add('ids', ids))
        .toString();
  }
}

class ProductOrderBodyBuilder
    implements Builder<ProductOrderBody, ProductOrderBodyBuilder> {
  _$ProductOrderBody? _$v;

  ListBuilder<int>? _ids;
  ListBuilder<int> get ids => _$this._ids ??= ListBuilder<int>();
  set ids(ListBuilder<int>? ids) => _$this._ids = ids;

  ProductOrderBodyBuilder() {
    ProductOrderBody._defaults(this);
  }

  ProductOrderBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _ids = $v.ids.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductOrderBody other) {
    _$v = other as _$ProductOrderBody;
  }

  @override
  void update(void Function(ProductOrderBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductOrderBody build() => _build();

  _$ProductOrderBody _build() {
    _$ProductOrderBody _$result;
    try {
      _$result = _$v ??
          _$ProductOrderBody._(
            ids: ids.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'ids';
        ids.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ProductOrderBody', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

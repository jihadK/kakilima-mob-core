// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ProductAvailabilityLabelEnum _$productAvailabilityLabelEnum_tersedia =
    const ProductAvailabilityLabelEnum._('tersedia');
const ProductAvailabilityLabelEnum _$productAvailabilityLabelEnum_habis =
    const ProductAvailabilityLabelEnum._('habis');
const ProductAvailabilityLabelEnum
    _$productAvailabilityLabelEnum_unknownDefaultOpenApi =
    const ProductAvailabilityLabelEnum._('unknownDefaultOpenApi');

ProductAvailabilityLabelEnum _$productAvailabilityLabelEnumValueOf(
    String name) {
  switch (name) {
    case 'tersedia':
      return _$productAvailabilityLabelEnum_tersedia;
    case 'habis':
      return _$productAvailabilityLabelEnum_habis;
    case 'unknownDefaultOpenApi':
      return _$productAvailabilityLabelEnum_unknownDefaultOpenApi;
    default:
      return _$productAvailabilityLabelEnum_unknownDefaultOpenApi;
  }
}

final BuiltSet<ProductAvailabilityLabelEnum>
    _$productAvailabilityLabelEnumValues =
    BuiltSet<ProductAvailabilityLabelEnum>(const <ProductAvailabilityLabelEnum>[
  _$productAvailabilityLabelEnum_tersedia,
  _$productAvailabilityLabelEnum_habis,
  _$productAvailabilityLabelEnum_unknownDefaultOpenApi,
]);

Serializer<ProductAvailabilityLabelEnum>
    _$productAvailabilityLabelEnumSerializer =
    _$ProductAvailabilityLabelEnumSerializer();

class _$ProductAvailabilityLabelEnumSerializer
    implements PrimitiveSerializer<ProductAvailabilityLabelEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'tersedia': 'Tersedia',
    'habis': 'Habis',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'Tersedia': 'tersedia',
    'Habis': 'habis',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[ProductAvailabilityLabelEnum];
  @override
  final String wireName = 'ProductAvailabilityLabelEnum';

  @override
  Object serialize(Serializers serializers, ProductAvailabilityLabelEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ProductAvailabilityLabelEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ProductAvailabilityLabelEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$Product extends Product {
  @override
  final int id;
  @override
  final String name;
  @override
  final int price;
  @override
  final String priceLabel;
  @override
  final String? unit;
  @override
  final String? description;
  @override
  final BuiltList<String> photoUrls;
  @override
  final bool isAvailable;
  @override
  final ProductAvailabilityLabelEnum availabilityLabel;

  factory _$Product([void Function(ProductBuilder)? updates]) =>
      (ProductBuilder()..update(updates))._build();

  _$Product._(
      {required this.id,
      required this.name,
      required this.price,
      required this.priceLabel,
      this.unit,
      this.description,
      required this.photoUrls,
      required this.isAvailable,
      required this.availabilityLabel})
      : super._();
  @override
  Product rebuild(void Function(ProductBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductBuilder toBuilder() => ProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Product &&
        id == other.id &&
        name == other.name &&
        price == other.price &&
        priceLabel == other.priceLabel &&
        unit == other.unit &&
        description == other.description &&
        photoUrls == other.photoUrls &&
        isAvailable == other.isAvailable &&
        availabilityLabel == other.availabilityLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jc(_$hash, priceLabel.hashCode);
    _$hash = $jc(_$hash, unit.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, photoUrls.hashCode);
    _$hash = $jc(_$hash, isAvailable.hashCode);
    _$hash = $jc(_$hash, availabilityLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Product')
          ..add('id', id)
          ..add('name', name)
          ..add('price', price)
          ..add('priceLabel', priceLabel)
          ..add('unit', unit)
          ..add('description', description)
          ..add('photoUrls', photoUrls)
          ..add('isAvailable', isAvailable)
          ..add('availabilityLabel', availabilityLabel))
        .toString();
  }
}

class ProductBuilder implements Builder<Product, ProductBuilder> {
  _$Product? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _price;
  int? get price => _$this._price;
  set price(int? price) => _$this._price = price;

  String? _priceLabel;
  String? get priceLabel => _$this._priceLabel;
  set priceLabel(String? priceLabel) => _$this._priceLabel = priceLabel;

  String? _unit;
  String? get unit => _$this._unit;
  set unit(String? unit) => _$this._unit = unit;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  ListBuilder<String>? _photoUrls;
  ListBuilder<String> get photoUrls =>
      _$this._photoUrls ??= ListBuilder<String>();
  set photoUrls(ListBuilder<String>? photoUrls) =>
      _$this._photoUrls = photoUrls;

  bool? _isAvailable;
  bool? get isAvailable => _$this._isAvailable;
  set isAvailable(bool? isAvailable) => _$this._isAvailable = isAvailable;

  ProductAvailabilityLabelEnum? _availabilityLabel;
  ProductAvailabilityLabelEnum? get availabilityLabel =>
      _$this._availabilityLabel;
  set availabilityLabel(ProductAvailabilityLabelEnum? availabilityLabel) =>
      _$this._availabilityLabel = availabilityLabel;

  ProductBuilder() {
    Product._defaults(this);
  }

  ProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _price = $v.price;
      _priceLabel = $v.priceLabel;
      _unit = $v.unit;
      _description = $v.description;
      _photoUrls = $v.photoUrls.toBuilder();
      _isAvailable = $v.isAvailable;
      _availabilityLabel = $v.availabilityLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Product other) {
    _$v = other as _$Product;
  }

  @override
  void update(void Function(ProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Product build() => _build();

  _$Product _build() {
    _$Product _$result;
    try {
      _$result = _$v ??
          _$Product._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'Product', 'id'),
            name:
                BuiltValueNullFieldError.checkNotNull(name, r'Product', 'name'),
            price: BuiltValueNullFieldError.checkNotNull(
                price, r'Product', 'price'),
            priceLabel: BuiltValueNullFieldError.checkNotNull(
                priceLabel, r'Product', 'priceLabel'),
            unit: unit,
            description: description,
            photoUrls: photoUrls.build(),
            isAvailable: BuiltValueNullFieldError.checkNotNull(
                isAvailable, r'Product', 'isAvailable'),
            availabilityLabel: BuiltValueNullFieldError.checkNotNull(
                availabilityLabel, r'Product', 'availabilityLabel'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'photoUrls';
        photoUrls.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'Product', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

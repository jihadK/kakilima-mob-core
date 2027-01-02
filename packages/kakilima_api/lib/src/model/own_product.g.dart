// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const OwnProductAvailabilityLabelEnum
    _$ownProductAvailabilityLabelEnum_tersedia =
    const OwnProductAvailabilityLabelEnum._('tersedia');
const OwnProductAvailabilityLabelEnum _$ownProductAvailabilityLabelEnum_habis =
    const OwnProductAvailabilityLabelEnum._('habis');
const OwnProductAvailabilityLabelEnum
    _$ownProductAvailabilityLabelEnum_unknownDefaultOpenApi =
    const OwnProductAvailabilityLabelEnum._('unknownDefaultOpenApi');

OwnProductAvailabilityLabelEnum _$ownProductAvailabilityLabelEnumValueOf(
    String name) {
  switch (name) {
    case 'tersedia':
      return _$ownProductAvailabilityLabelEnum_tersedia;
    case 'habis':
      return _$ownProductAvailabilityLabelEnum_habis;
    case 'unknownDefaultOpenApi':
      return _$ownProductAvailabilityLabelEnum_unknownDefaultOpenApi;
    default:
      return _$ownProductAvailabilityLabelEnum_unknownDefaultOpenApi;
  }
}

final BuiltSet<OwnProductAvailabilityLabelEnum>
    _$ownProductAvailabilityLabelEnumValues = BuiltSet<
        OwnProductAvailabilityLabelEnum>(const <OwnProductAvailabilityLabelEnum>[
  _$ownProductAvailabilityLabelEnum_tersedia,
  _$ownProductAvailabilityLabelEnum_habis,
  _$ownProductAvailabilityLabelEnum_unknownDefaultOpenApi,
]);

Serializer<OwnProductAvailabilityLabelEnum>
    _$ownProductAvailabilityLabelEnumSerializer =
    _$OwnProductAvailabilityLabelEnumSerializer();

class _$OwnProductAvailabilityLabelEnumSerializer
    implements PrimitiveSerializer<OwnProductAvailabilityLabelEnum> {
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
  final Iterable<Type> types = const <Type>[OwnProductAvailabilityLabelEnum];
  @override
  final String wireName = 'OwnProductAvailabilityLabelEnum';

  @override
  Object serialize(
          Serializers serializers, OwnProductAvailabilityLabelEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  OwnProductAvailabilityLabelEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      OwnProductAvailabilityLabelEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$OwnProduct extends OwnProduct {
  @override
  final int id;
  @override
  final DateTime updatedAt;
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
  final BuiltList<ProductPhoto> photos;
  @override
  final bool isAvailable;
  @override
  final OwnProductAvailabilityLabelEnum availabilityLabel;
  @override
  final bool trackStock;
  @override
  final int? stockQty;
  @override
  final int sortOrder;
  @override
  final ProductHiddenByAdmin? hiddenByAdmin;
  @override
  final bool updatedByAdmin;

  factory _$OwnProduct([void Function(OwnProductBuilder)? updates]) =>
      (OwnProductBuilder()..update(updates))._build();

  _$OwnProduct._(
      {required this.id,
      required this.updatedAt,
      required this.name,
      required this.price,
      required this.priceLabel,
      this.unit,
      this.description,
      required this.photos,
      required this.isAvailable,
      required this.availabilityLabel,
      required this.trackStock,
      this.stockQty,
      required this.sortOrder,
      this.hiddenByAdmin,
      required this.updatedByAdmin})
      : super._();
  @override
  OwnProduct rebuild(void Function(OwnProductBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OwnProductBuilder toBuilder() => OwnProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OwnProduct &&
        id == other.id &&
        updatedAt == other.updatedAt &&
        name == other.name &&
        price == other.price &&
        priceLabel == other.priceLabel &&
        unit == other.unit &&
        description == other.description &&
        photos == other.photos &&
        isAvailable == other.isAvailable &&
        availabilityLabel == other.availabilityLabel &&
        trackStock == other.trackStock &&
        stockQty == other.stockQty &&
        sortOrder == other.sortOrder &&
        hiddenByAdmin == other.hiddenByAdmin &&
        updatedByAdmin == other.updatedByAdmin;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jc(_$hash, priceLabel.hashCode);
    _$hash = $jc(_$hash, unit.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, photos.hashCode);
    _$hash = $jc(_$hash, isAvailable.hashCode);
    _$hash = $jc(_$hash, availabilityLabel.hashCode);
    _$hash = $jc(_$hash, trackStock.hashCode);
    _$hash = $jc(_$hash, stockQty.hashCode);
    _$hash = $jc(_$hash, sortOrder.hashCode);
    _$hash = $jc(_$hash, hiddenByAdmin.hashCode);
    _$hash = $jc(_$hash, updatedByAdmin.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OwnProduct')
          ..add('id', id)
          ..add('updatedAt', updatedAt)
          ..add('name', name)
          ..add('price', price)
          ..add('priceLabel', priceLabel)
          ..add('unit', unit)
          ..add('description', description)
          ..add('photos', photos)
          ..add('isAvailable', isAvailable)
          ..add('availabilityLabel', availabilityLabel)
          ..add('trackStock', trackStock)
          ..add('stockQty', stockQty)
          ..add('sortOrder', sortOrder)
          ..add('hiddenByAdmin', hiddenByAdmin)
          ..add('updatedByAdmin', updatedByAdmin))
        .toString();
  }
}

class OwnProductBuilder implements Builder<OwnProduct, OwnProductBuilder> {
  _$OwnProduct? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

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

  ListBuilder<ProductPhoto>? _photos;
  ListBuilder<ProductPhoto> get photos =>
      _$this._photos ??= ListBuilder<ProductPhoto>();
  set photos(ListBuilder<ProductPhoto>? photos) => _$this._photos = photos;

  bool? _isAvailable;
  bool? get isAvailable => _$this._isAvailable;
  set isAvailable(bool? isAvailable) => _$this._isAvailable = isAvailable;

  OwnProductAvailabilityLabelEnum? _availabilityLabel;
  OwnProductAvailabilityLabelEnum? get availabilityLabel =>
      _$this._availabilityLabel;
  set availabilityLabel(OwnProductAvailabilityLabelEnum? availabilityLabel) =>
      _$this._availabilityLabel = availabilityLabel;

  bool? _trackStock;
  bool? get trackStock => _$this._trackStock;
  set trackStock(bool? trackStock) => _$this._trackStock = trackStock;

  int? _stockQty;
  int? get stockQty => _$this._stockQty;
  set stockQty(int? stockQty) => _$this._stockQty = stockQty;

  int? _sortOrder;
  int? get sortOrder => _$this._sortOrder;
  set sortOrder(int? sortOrder) => _$this._sortOrder = sortOrder;

  ProductHiddenByAdminBuilder? _hiddenByAdmin;
  ProductHiddenByAdminBuilder get hiddenByAdmin =>
      _$this._hiddenByAdmin ??= ProductHiddenByAdminBuilder();
  set hiddenByAdmin(ProductHiddenByAdminBuilder? hiddenByAdmin) =>
      _$this._hiddenByAdmin = hiddenByAdmin;

  bool? _updatedByAdmin;
  bool? get updatedByAdmin => _$this._updatedByAdmin;
  set updatedByAdmin(bool? updatedByAdmin) =>
      _$this._updatedByAdmin = updatedByAdmin;

  OwnProductBuilder() {
    OwnProduct._defaults(this);
  }

  OwnProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _updatedAt = $v.updatedAt;
      _name = $v.name;
      _price = $v.price;
      _priceLabel = $v.priceLabel;
      _unit = $v.unit;
      _description = $v.description;
      _photos = $v.photos.toBuilder();
      _isAvailable = $v.isAvailable;
      _availabilityLabel = $v.availabilityLabel;
      _trackStock = $v.trackStock;
      _stockQty = $v.stockQty;
      _sortOrder = $v.sortOrder;
      _hiddenByAdmin = $v.hiddenByAdmin?.toBuilder();
      _updatedByAdmin = $v.updatedByAdmin;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OwnProduct other) {
    _$v = other as _$OwnProduct;
  }

  @override
  void update(void Function(OwnProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OwnProduct build() => _build();

  _$OwnProduct _build() {
    _$OwnProduct _$result;
    try {
      _$result = _$v ??
          _$OwnProduct._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'OwnProduct', 'id'),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
                updatedAt, r'OwnProduct', 'updatedAt'),
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'OwnProduct', 'name'),
            price: BuiltValueNullFieldError.checkNotNull(
                price, r'OwnProduct', 'price'),
            priceLabel: BuiltValueNullFieldError.checkNotNull(
                priceLabel, r'OwnProduct', 'priceLabel'),
            unit: unit,
            description: description,
            photos: photos.build(),
            isAvailable: BuiltValueNullFieldError.checkNotNull(
                isAvailable, r'OwnProduct', 'isAvailable'),
            availabilityLabel: BuiltValueNullFieldError.checkNotNull(
                availabilityLabel, r'OwnProduct', 'availabilityLabel'),
            trackStock: BuiltValueNullFieldError.checkNotNull(
                trackStock, r'OwnProduct', 'trackStock'),
            stockQty: stockQty,
            sortOrder: BuiltValueNullFieldError.checkNotNull(
                sortOrder, r'OwnProduct', 'sortOrder'),
            hiddenByAdmin: _hiddenByAdmin?.build(),
            updatedByAdmin: BuiltValueNullFieldError.checkNotNull(
                updatedByAdmin, r'OwnProduct', 'updatedByAdmin'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'photos';
        photos.build();

        _$failedField = 'hiddenByAdmin';
        _hiddenByAdmin?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'OwnProduct', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

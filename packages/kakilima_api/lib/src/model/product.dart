//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product.g.dart';

/// Product
///
/// Properties:
/// * [id]
/// * [name]
/// * [price] - Rupiah.
/// * [priceLabel]
/// * [unit]
/// * [description]
/// * [photoUrls] - Boleh `[]` — foto produk boleh menyusul (KPT-136); app memakai ilustrasi makanan pengganti (AT3-20).
/// * [isAvailable]
/// * [availabilityLabel]
@BuiltValue()
abstract class Product implements Built<Product, ProductBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  /// Rupiah.
  @BuiltValueField(wireName: r'price')
  int get price;

  @BuiltValueField(wireName: r'price_label')
  String get priceLabel;

  @BuiltValueField(wireName: r'unit')
  String? get unit;

  @BuiltValueField(wireName: r'description')
  String? get description;

  /// Boleh `[]` — foto produk boleh menyusul (KPT-136); app memakai ilustrasi makanan pengganti (AT3-20).
  @BuiltValueField(wireName: r'photo_urls')
  BuiltList<String> get photoUrls;

  @BuiltValueField(wireName: r'is_available')
  bool get isAvailable;

  @BuiltValueField(wireName: r'availability_label')
  ProductAvailabilityLabelEnum get availabilityLabel;
  // enum availabilityLabelEnum {  Tersedia,  Habis,  };

  Product._();

  factory Product([void updates(ProductBuilder b)]) = _$Product;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Product> get serializer => _$ProductSerializer();
}

class _$ProductSerializer implements PrimitiveSerializer<Product> {
  @override
  final Iterable<Type> types = const [Product, _$Product];

  @override
  final String wireName = r'Product';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Product object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'price';
    yield serializers.serialize(
      object.price,
      specifiedType: const FullType(int),
    );
    yield r'price_label';
    yield serializers.serialize(
      object.priceLabel,
      specifiedType: const FullType(String),
    );
    yield r'unit';
    yield object.unit == null
        ? null
        : serializers.serialize(
            object.unit,
            specifiedType: const FullType.nullable(String),
          );
    yield r'description';
    yield object.description == null
        ? null
        : serializers.serialize(
            object.description,
            specifiedType: const FullType.nullable(String),
          );
    yield r'photo_urls';
    yield serializers.serialize(
      object.photoUrls,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'is_available';
    yield serializers.serialize(
      object.isAvailable,
      specifiedType: const FullType(bool),
    );
    yield r'availability_label';
    yield serializers.serialize(
      object.availabilityLabel,
      specifiedType: const FullType(ProductAvailabilityLabelEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Product object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object,
            specifiedType: specifiedType)
        .toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProductBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.price = valueDes;
          break;
        case r'price_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.priceLabel = valueDes;
          break;
        case r'unit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.unit = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'photo_urls':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.photoUrls.replace(valueDes);
          break;
        case r'is_available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isAvailable = valueDes;
          break;
        case r'availability_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductAvailabilityLabelEnum),
          ) as ProductAvailabilityLabelEnum;
          result.availabilityLabel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Product deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

class ProductAvailabilityLabelEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'Tersedia')
  static const ProductAvailabilityLabelEnum tersedia =
      _$productAvailabilityLabelEnum_tersedia;
  @BuiltValueEnumConst(wireName: r'Habis')
  static const ProductAvailabilityLabelEnum habis =
      _$productAvailabilityLabelEnum_habis;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const ProductAvailabilityLabelEnum unknownDefaultOpenApi =
      _$productAvailabilityLabelEnum_unknownDefaultOpenApi;

  static Serializer<ProductAvailabilityLabelEnum> get serializer =>
      _$productAvailabilityLabelEnumSerializer;

  const ProductAvailabilityLabelEnum._(String name) : super(name);

  static BuiltSet<ProductAvailabilityLabelEnum> get values =>
      _$productAvailabilityLabelEnumValues;
  static ProductAvailabilityLabelEnum valueOf(String name) =>
      _$productAvailabilityLabelEnumValueOf(name);
}

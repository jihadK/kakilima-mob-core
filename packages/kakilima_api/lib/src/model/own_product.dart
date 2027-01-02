//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/product_photo.dart';
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/product_hidden_by_admin.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'own_product.g.dart';

/// OwnProduct
///
/// Properties:
/// * [id]
/// * [updatedAt] - Dikirim kembali sebagai kunci optimistik di E42 (`VersionStamp`). E43 Tersedia/Habis tidak memakainya.
/// * [name]
/// * [price]
/// * [priceLabel]
/// * [unit]
/// * [description]
/// * [photos] - Boleh kosong (KPT-136) — app menampilkan \"Belum ada foto\" + ilustrasi.
/// * [isAvailable]
/// * [availabilityLabel]
/// * [trackStock]
/// * [stockQty] - Hanya bila `track_stock`; tidak pernah dikirim ke pembeli (KPT-127).
/// * [sortOrder]
/// * [hiddenByAdmin]
/// * [updatedByAdmin] - Terakhir diubah Admin — label \"Diubah Admin\" (AT2-24).
@BuiltValue()
abstract class OwnProduct implements Built<OwnProduct, OwnProductBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  /// Dikirim kembali sebagai kunci optimistik di E42 (`VersionStamp`). E43 Tersedia/Habis tidak memakainya.
  @BuiltValueField(wireName: r'updated_at')
  DateTime get updatedAt;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'price')
  int get price;

  @BuiltValueField(wireName: r'price_label')
  String get priceLabel;

  @BuiltValueField(wireName: r'unit')
  String? get unit;

  @BuiltValueField(wireName: r'description')
  String? get description;

  /// Boleh kosong (KPT-136) — app menampilkan \"Belum ada foto\" + ilustrasi.
  @BuiltValueField(wireName: r'photos')
  BuiltList<ProductPhoto> get photos;

  @BuiltValueField(wireName: r'is_available')
  bool get isAvailable;

  @BuiltValueField(wireName: r'availability_label')
  OwnProductAvailabilityLabelEnum get availabilityLabel;
  // enum availabilityLabelEnum {  Tersedia,  Habis,  };

  @BuiltValueField(wireName: r'track_stock')
  bool get trackStock;

  /// Hanya bila `track_stock`; tidak pernah dikirim ke pembeli (KPT-127).
  @BuiltValueField(wireName: r'stock_qty')
  int? get stockQty;

  @BuiltValueField(wireName: r'sort_order')
  int get sortOrder;

  @BuiltValueField(wireName: r'hidden_by_admin')
  ProductHiddenByAdmin? get hiddenByAdmin;

  /// Terakhir diubah Admin — label \"Diubah Admin\" (AT2-24).
  @BuiltValueField(wireName: r'updated_by_admin')
  bool get updatedByAdmin;

  OwnProduct._();

  factory OwnProduct([void updates(OwnProductBuilder b)]) = _$OwnProduct;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OwnProductBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OwnProduct> get serializer => _$OwnProductSerializer();
}

class _$OwnProductSerializer implements PrimitiveSerializer<OwnProduct> {
  @override
  final Iterable<Type> types = const [OwnProduct, _$OwnProduct];

  @override
  final String wireName = r'OwnProduct';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OwnProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'updated_at';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(DateTime),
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
    yield r'photos';
    yield serializers.serialize(
      object.photos,
      specifiedType: const FullType(BuiltList, [FullType(ProductPhoto)]),
    );
    yield r'is_available';
    yield serializers.serialize(
      object.isAvailable,
      specifiedType: const FullType(bool),
    );
    yield r'availability_label';
    yield serializers.serialize(
      object.availabilityLabel,
      specifiedType: const FullType(OwnProductAvailabilityLabelEnum),
    );
    yield r'track_stock';
    yield serializers.serialize(
      object.trackStock,
      specifiedType: const FullType(bool),
    );
    yield r'stock_qty';
    yield object.stockQty == null
        ? null
        : serializers.serialize(
            object.stockQty,
            specifiedType: const FullType.nullable(int),
          );
    yield r'sort_order';
    yield serializers.serialize(
      object.sortOrder,
      specifiedType: const FullType(int),
    );
    yield r'hidden_by_admin';
    yield object.hiddenByAdmin == null
        ? null
        : serializers.serialize(
            object.hiddenByAdmin,
            specifiedType: const FullType.nullable(ProductHiddenByAdmin),
          );
    yield r'updated_by_admin';
    yield serializers.serialize(
      object.updatedByAdmin,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OwnProduct object, {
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
    required OwnProductBuilder result,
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
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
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
        case r'photos':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ProductPhoto)]),
          ) as BuiltList<ProductPhoto>;
          result.photos.replace(valueDes);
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
            specifiedType: const FullType(OwnProductAvailabilityLabelEnum),
          ) as OwnProductAvailabilityLabelEnum;
          result.availabilityLabel = valueDes;
          break;
        case r'track_stock':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.trackStock = valueDes;
          break;
        case r'stock_qty':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.stockQty = valueDes;
          break;
        case r'sort_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.sortOrder = valueDes;
          break;
        case r'hidden_by_admin':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ProductHiddenByAdmin),
          ) as ProductHiddenByAdmin?;
          if (valueDes == null) continue;
          result.hiddenByAdmin.replace(valueDes);
          break;
        case r'updated_by_admin':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.updatedByAdmin = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OwnProduct deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OwnProductBuilder();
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

class OwnProductAvailabilityLabelEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'Tersedia')
  static const OwnProductAvailabilityLabelEnum tersedia =
      _$ownProductAvailabilityLabelEnum_tersedia;
  @BuiltValueEnumConst(wireName: r'Habis')
  static const OwnProductAvailabilityLabelEnum habis =
      _$ownProductAvailabilityLabelEnum_habis;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const OwnProductAvailabilityLabelEnum unknownDefaultOpenApi =
      _$ownProductAvailabilityLabelEnum_unknownDefaultOpenApi;

  static Serializer<OwnProductAvailabilityLabelEnum> get serializer =>
      _$ownProductAvailabilityLabelEnumSerializer;

  const OwnProductAvailabilityLabelEnum._(String name) : super(name);

  static BuiltSet<OwnProductAvailabilityLabelEnum> get values =>
      _$ownProductAvailabilityLabelEnumValues;
  static OwnProductAvailabilityLabelEnum valueOf(String name) =>
      _$ownProductAvailabilityLabelEnumValueOf(name);
}

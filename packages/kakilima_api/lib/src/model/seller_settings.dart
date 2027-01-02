//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/timezone_label.dart';
import 'package:kakilima_api/src/model/seller_type.dart';
import 'package:kakilima_api/src/model/category_ref.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_settings.g.dart';

/// Isi H24 Pengaturan Lapak. Nama usaha, kategori, dan tipe lapak hanya untuk dibaca — diubah lewat Admin (KPT-138).
///
/// Properties:
/// * [businessName]
/// * [category]
/// * [sellerType]
/// * [sellerTypeLabel]
/// * [updatedByAdmin] - Pengaturan terakhir diubah Admin — label \"Diubah Admin\" (AT2-24).
/// * [timezone]
/// * [timezoneLabel]
/// * [deliveryEnabled]
/// * [deliveryFee]
/// * [deliveryRadiusKm] - `null` = pakai parameter `pesanan.radius_antar_default_km`.
/// * [deliveryRadiusDefaultKm] - Nilai parameter saat ini.
/// * [showContact]
/// * [stallPhotoUrl] - Salinan publik foto lapak 640 px (`media/stall/{acak}_640.jpg`, AT2-25, KPT-158) untuk pratinjau H24; `null` bila belum ada salinan.
@BuiltValue()
abstract class SellerSettings
    implements Built<SellerSettings, SellerSettingsBuilder> {
  @BuiltValueField(wireName: r'business_name')
  String get businessName;

  @BuiltValueField(wireName: r'category')
  CategoryRef get category;

  @BuiltValueField(wireName: r'seller_type')
  SellerType get sellerType;
  // enum sellerTypeEnum {  KELILING,  MANGKAL,  KEDUANYA,  };

  @BuiltValueField(wireName: r'seller_type_label')
  String get sellerTypeLabel;

  /// Pengaturan terakhir diubah Admin — label \"Diubah Admin\" (AT2-24).
  @BuiltValueField(wireName: r'updated_by_admin')
  bool get updatedByAdmin;

  @BuiltValueField(wireName: r'timezone')
  TimezoneId get timezone;
  // enum timezoneEnum {  Asia/Jakarta,  Asia/Makassar,  Asia/Jayapura,  };

  @BuiltValueField(wireName: r'timezone_label')
  TimezoneLabel get timezoneLabel;
  // enum timezoneLabelEnum {  WIB,  WITA,  WIT,  };

  @BuiltValueField(wireName: r'delivery_enabled')
  bool get deliveryEnabled;

  @BuiltValueField(wireName: r'delivery_fee')
  int get deliveryFee;

  /// `null` = pakai parameter `pesanan.radius_antar_default_km`.
  @BuiltValueField(wireName: r'delivery_radius_km')
  num? get deliveryRadiusKm;

  /// Nilai parameter saat ini.
  @BuiltValueField(wireName: r'delivery_radius_default_km')
  num get deliveryRadiusDefaultKm;

  @BuiltValueField(wireName: r'show_contact')
  bool get showContact;

  /// Salinan publik foto lapak 640 px (`media/stall/{acak}_640.jpg`, AT2-25, KPT-158) untuk pratinjau H24; `null` bila belum ada salinan.
  @BuiltValueField(wireName: r'stall_photo_url')
  String? get stallPhotoUrl;

  SellerSettings._();

  factory SellerSettings([void updates(SellerSettingsBuilder b)]) =
      _$SellerSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerSettingsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerSettings> get serializer =>
      _$SellerSettingsSerializer();
}

class _$SellerSettingsSerializer
    implements PrimitiveSerializer<SellerSettings> {
  @override
  final Iterable<Type> types = const [SellerSettings, _$SellerSettings];

  @override
  final String wireName = r'SellerSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'business_name';
    yield serializers.serialize(
      object.businessName,
      specifiedType: const FullType(String),
    );
    yield r'category';
    yield serializers.serialize(
      object.category,
      specifiedType: const FullType(CategoryRef),
    );
    yield r'seller_type';
    yield serializers.serialize(
      object.sellerType,
      specifiedType: const FullType(SellerType),
    );
    yield r'seller_type_label';
    yield serializers.serialize(
      object.sellerTypeLabel,
      specifiedType: const FullType(String),
    );
    yield r'updated_by_admin';
    yield serializers.serialize(
      object.updatedByAdmin,
      specifiedType: const FullType(bool),
    );
    yield r'timezone';
    yield serializers.serialize(
      object.timezone,
      specifiedType: const FullType(TimezoneId),
    );
    yield r'timezone_label';
    yield serializers.serialize(
      object.timezoneLabel,
      specifiedType: const FullType(TimezoneLabel),
    );
    yield r'delivery_enabled';
    yield serializers.serialize(
      object.deliveryEnabled,
      specifiedType: const FullType(bool),
    );
    yield r'delivery_fee';
    yield serializers.serialize(
      object.deliveryFee,
      specifiedType: const FullType(int),
    );
    yield r'delivery_radius_km';
    yield object.deliveryRadiusKm == null
        ? null
        : serializers.serialize(
            object.deliveryRadiusKm,
            specifiedType: const FullType.nullable(num),
          );
    yield r'delivery_radius_default_km';
    yield serializers.serialize(
      object.deliveryRadiusDefaultKm,
      specifiedType: const FullType(num),
    );
    yield r'show_contact';
    yield serializers.serialize(
      object.showContact,
      specifiedType: const FullType(bool),
    );
    yield r'stall_photo_url';
    yield object.stallPhotoUrl == null
        ? null
        : serializers.serialize(
            object.stallPhotoUrl,
            specifiedType: const FullType.nullable(String),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerSettings object, {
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
    required SellerSettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'business_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.businessName = valueDes;
          break;
        case r'category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CategoryRef),
          ) as CategoryRef;
          result.category.replace(valueDes);
          break;
        case r'seller_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellerType),
          ) as SellerType;
          result.sellerType = valueDes;
          break;
        case r'seller_type_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sellerTypeLabel = valueDes;
          break;
        case r'updated_by_admin':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.updatedByAdmin = valueDes;
          break;
        case r'timezone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimezoneId),
          ) as TimezoneId;
          result.timezone = valueDes;
          break;
        case r'timezone_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimezoneLabel),
          ) as TimezoneLabel;
          result.timezoneLabel = valueDes;
          break;
        case r'delivery_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.deliveryEnabled = valueDes;
          break;
        case r'delivery_fee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.deliveryFee = valueDes;
          break;
        case r'delivery_radius_km':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.deliveryRadiusKm = valueDes;
          break;
        case r'delivery_radius_default_km':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.deliveryRadiusDefaultKm = valueDes;
          break;
        case r'show_contact':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.showContact = valueDes;
          break;
        case r'stall_photo_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.stallPhotoUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SellerSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerSettingsBuilder();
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

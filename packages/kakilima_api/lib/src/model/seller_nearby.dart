//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/selling_mode.dart';
import 'package:kakilima_api/src/model/spot_ref.dart';
import 'package:kakilima_api/src/model/timezone_label.dart';
import 'package:kakilima_api/src/model/lat_lng.dart';
import 'package:kakilima_api/src/model/schedule_today.dart';
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/seller_type.dart';
import 'package:kakilima_api/src/model/selling_status.dart';
import 'package:kakilima_api/src/model/presence.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:kakilima_api/src/model/browse_category.dart';
import 'package:kakilima_api/src/model/completion.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_nearby.g.dart';

/// SellerNearby
///
/// Properties:
/// * [id]
/// * [businessName]
/// * [category]
/// * [sellerType]
/// * [sellerTypeLabel]
/// * [stallPhotoUrl] - URL salinan publik foto lapak **160 px** (`media/stall/{acak}_160.jpg`, AT2-25/27), terpisah dari folder privat (foto KTP & asli foto lapak, KPT-158). `null` bila salinan belum ada → ilustrasi gerobak umum (AT3-20).
/// * [presence]
/// * [sellingStatus]
/// * [sellingStatusLabel] - STATUS_FLOW §6. `USUAL` selalu `OFFLINE` / \"Tidak Berjualan\" (AT3-03).
/// * [sellingMode] - Hanya untuk `LIVE`.
/// * [sellingModeLabel]
/// * [position] - Titik pin. `LIVE` Keliling = posisi terakhir; `LIVE` Mangkal = tempat yang sedang dipakai; `USUAL` = tempat tersimpan terdekat.
/// * [spot] - Tempat mangkal baris ini (`USUAL` dan `LIVE` Mangkal); `null` untuk `LIVE` Keliling.
/// * [distanceM] - Jarak dari `meta.center` (pusat terbulat), meter.
/// * [distanceLabel] - AT3-17: < 100 m → \"< 100 m\"; < 1 km → kelipatan 50 m (\"± 150 m\"); ≥ 1 km → satu desimal (\"1,2 km\").
/// * [deliveryAvailable] - Penanda \"Bisa diantar\" (AT3-10); selalu `false` untuk `USUAL` dan ISTIRAHAT.
/// * [deliveryFee] - Ongkir Rupiah, hanya bila `delivery_available`.
/// * [completion]
/// * [matchedProducts] - Nama produk yang cocok dengan `q` (Tahap B); kosong bila tidak ada.
/// * [scheduleToday] - Jadwal hari ini di tempat baris ini; `null` bila tidak ada (selalu `null` di Tahap A).
/// * [timezone]
/// * [timezoneLabel]
@BuiltValue()
abstract class SellerNearby
    implements Built<SellerNearby, SellerNearbyBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'business_name')
  String get businessName;

  @BuiltValueField(wireName: r'category')
  BrowseCategory get category;

  @BuiltValueField(wireName: r'seller_type')
  SellerType get sellerType;
  // enum sellerTypeEnum {  KELILING,  MANGKAL,  KEDUANYA,  };

  @BuiltValueField(wireName: r'seller_type_label')
  String get sellerTypeLabel;

  /// URL salinan publik foto lapak **160 px** (`media/stall/{acak}_160.jpg`, AT2-25/27), terpisah dari folder privat (foto KTP & asli foto lapak, KPT-158). `null` bila salinan belum ada → ilustrasi gerobak umum (AT3-20).
  @BuiltValueField(wireName: r'stall_photo_url')
  String? get stallPhotoUrl;

  @BuiltValueField(wireName: r'presence')
  Presence get presence;
  // enum presenceEnum {  LIVE,  USUAL,  };

  @BuiltValueField(wireName: r'selling_status')
  SellingStatus get sellingStatus;
  // enum sellingStatusEnum {  OFFLINE,  BERJUALAN,  ISTIRAHAT,  };

  /// STATUS_FLOW §6. `USUAL` selalu `OFFLINE` / \"Tidak Berjualan\" (AT3-03).
  @BuiltValueField(wireName: r'selling_status_label')
  String get sellingStatusLabel;

  /// Hanya untuk `LIVE`.
  @BuiltValueField(wireName: r'selling_mode')
  SellingMode? get sellingMode;
  // enum sellingModeEnum {  KELILING,  MANGKAL,  };

  @BuiltValueField(wireName: r'selling_mode_label')
  String? get sellingModeLabel;

  /// Titik pin. `LIVE` Keliling = posisi terakhir; `LIVE` Mangkal = tempat yang sedang dipakai; `USUAL` = tempat tersimpan terdekat.
  @BuiltValueField(wireName: r'position')
  LatLng get position;

  /// Tempat mangkal baris ini (`USUAL` dan `LIVE` Mangkal); `null` untuk `LIVE` Keliling.
  @BuiltValueField(wireName: r'spot')
  SpotRef? get spot;

  /// Jarak dari `meta.center` (pusat terbulat), meter.
  @BuiltValueField(wireName: r'distance_m')
  int get distanceM;

  /// AT3-17: < 100 m → \"< 100 m\"; < 1 km → kelipatan 50 m (\"± 150 m\"); ≥ 1 km → satu desimal (\"1,2 km\").
  @BuiltValueField(wireName: r'distance_label')
  String get distanceLabel;

  /// Penanda \"Bisa diantar\" (AT3-10); selalu `false` untuk `USUAL` dan ISTIRAHAT.
  @BuiltValueField(wireName: r'delivery_available')
  bool get deliveryAvailable;

  /// Ongkir Rupiah, hanya bila `delivery_available`.
  @BuiltValueField(wireName: r'delivery_fee')
  int? get deliveryFee;

  @BuiltValueField(wireName: r'completion')
  Completion get completion;

  /// Nama produk yang cocok dengan `q` (Tahap B); kosong bila tidak ada.
  @BuiltValueField(wireName: r'matched_products')
  BuiltList<String> get matchedProducts;

  /// Jadwal hari ini di tempat baris ini; `null` bila tidak ada (selalu `null` di Tahap A).
  @BuiltValueField(wireName: r'schedule_today')
  ScheduleToday? get scheduleToday;

  @BuiltValueField(wireName: r'timezone')
  TimezoneId get timezone;
  // enum timezoneEnum {  Asia/Jakarta,  Asia/Makassar,  Asia/Jayapura,  };

  @BuiltValueField(wireName: r'timezone_label')
  TimezoneLabel get timezoneLabel;
  // enum timezoneLabelEnum {  WIB,  WITA,  WIT,  };

  SellerNearby._();

  factory SellerNearby([void updates(SellerNearbyBuilder b)]) = _$SellerNearby;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerNearbyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerNearby> get serializer => _$SellerNearbySerializer();
}

class _$SellerNearbySerializer implements PrimitiveSerializer<SellerNearby> {
  @override
  final Iterable<Type> types = const [SellerNearby, _$SellerNearby];

  @override
  final String wireName = r'SellerNearby';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerNearby object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'business_name';
    yield serializers.serialize(
      object.businessName,
      specifiedType: const FullType(String),
    );
    yield r'category';
    yield serializers.serialize(
      object.category,
      specifiedType: const FullType(BrowseCategory),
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
    yield r'stall_photo_url';
    yield object.stallPhotoUrl == null
        ? null
        : serializers.serialize(
            object.stallPhotoUrl,
            specifiedType: const FullType.nullable(String),
          );
    yield r'presence';
    yield serializers.serialize(
      object.presence,
      specifiedType: const FullType(Presence),
    );
    yield r'selling_status';
    yield serializers.serialize(
      object.sellingStatus,
      specifiedType: const FullType(SellingStatus),
    );
    yield r'selling_status_label';
    yield serializers.serialize(
      object.sellingStatusLabel,
      specifiedType: const FullType(String),
    );
    yield r'selling_mode';
    yield object.sellingMode == null
        ? null
        : serializers.serialize(
            object.sellingMode,
            specifiedType: const FullType.nullable(SellingMode),
          );
    yield r'selling_mode_label';
    yield object.sellingModeLabel == null
        ? null
        : serializers.serialize(
            object.sellingModeLabel,
            specifiedType: const FullType.nullable(String),
          );
    yield r'position';
    yield serializers.serialize(
      object.position,
      specifiedType: const FullType(LatLng),
    );
    yield r'spot';
    yield object.spot == null
        ? null
        : serializers.serialize(
            object.spot,
            specifiedType: const FullType.nullable(SpotRef),
          );
    yield r'distance_m';
    yield serializers.serialize(
      object.distanceM,
      specifiedType: const FullType(int),
    );
    yield r'distance_label';
    yield serializers.serialize(
      object.distanceLabel,
      specifiedType: const FullType(String),
    );
    yield r'delivery_available';
    yield serializers.serialize(
      object.deliveryAvailable,
      specifiedType: const FullType(bool),
    );
    yield r'delivery_fee';
    yield object.deliveryFee == null
        ? null
        : serializers.serialize(
            object.deliveryFee,
            specifiedType: const FullType.nullable(int),
          );
    yield r'completion';
    yield serializers.serialize(
      object.completion,
      specifiedType: const FullType(Completion),
    );
    yield r'matched_products';
    yield serializers.serialize(
      object.matchedProducts,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'schedule_today';
    yield object.scheduleToday == null
        ? null
        : serializers.serialize(
            object.scheduleToday,
            specifiedType: const FullType.nullable(ScheduleToday),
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
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerNearby object, {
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
    required SellerNearbyBuilder result,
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
            specifiedType: const FullType(BrowseCategory),
          ) as BrowseCategory;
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
        case r'stall_photo_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.stallPhotoUrl = valueDes;
          break;
        case r'presence':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Presence),
          ) as Presence;
          result.presence = valueDes;
          break;
        case r'selling_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellingStatus),
          ) as SellingStatus;
          result.sellingStatus = valueDes;
          break;
        case r'selling_status_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sellingStatusLabel = valueDes;
          break;
        case r'selling_mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SellingMode),
          ) as SellingMode?;
          if (valueDes == null) continue;
          result.sellingMode = valueDes;
          break;
        case r'selling_mode_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sellingModeLabel = valueDes;
          break;
        case r'position':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LatLng),
          ) as LatLng;
          result.position.replace(valueDes);
          break;
        case r'spot':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SpotRef),
          ) as SpotRef?;
          if (valueDes == null) continue;
          result.spot.replace(valueDes);
          break;
        case r'distance_m':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.distanceM = valueDes;
          break;
        case r'distance_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.distanceLabel = valueDes;
          break;
        case r'delivery_available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.deliveryAvailable = valueDes;
          break;
        case r'delivery_fee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.deliveryFee = valueDes;
          break;
        case r'completion':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Completion),
          ) as Completion;
          result.completion.replace(valueDes);
          break;
        case r'matched_products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.matchedProducts.replace(valueDes);
          break;
        case r'schedule_today':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ScheduleToday),
          ) as ScheduleToday?;
          if (valueDes == null) continue;
          result.scheduleToday.replace(valueDes);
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SellerNearby deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerNearbyBuilder();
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

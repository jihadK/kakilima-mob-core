//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/selling_mode.dart';
import 'package:kakilima_api/src/model/timezone_label.dart';
import 'package:kakilima_api/src/model/lat_lng.dart';
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/seller_type.dart';
import 'package:kakilima_api/src/model/selling_status.dart';
import 'package:kakilima_api/src/model/presence.dart';
import 'package:kakilima_api/src/model/seller_spot.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:kakilima_api/src/model/browse_category.dart';
import 'package:kakilima_api/src/model/completion.dart';
import 'package:kakilima_api/src/model/seller_delivery.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_detail.g.dart';

/// SellerDetail
///
/// Properties:
/// * [id]
/// * [businessName]
/// * [category]
/// * [sellerType]
/// * [sellerTypeLabel]
/// * [stallPhotoUrl] - URL salinan publik foto lapak **640 px** (`media/stall/{acak}_640.jpg`, AT2-25, KPT-158). `null` bila salinan belum ada → ilustrasi gerobak umum (AT3-20).
/// * [presence] - `null` bila tidak `LIVE` dan tidak punya tempat tersimpan.
/// * [sellingStatus]
/// * [sellingStatusLabel]
/// * [sellingMode]
/// * [sellingModeLabel]
/// * [statusText] - \"Sedang keliling\", \"Sedang mangkal di {tempat}\", \"Istirahat · belum menerima pesanan\", \"Tidak sedang berjualan\".
/// * [position] - Posisi live (hanya `LIVE`); selain itu `null` — tempat ada di `spots`.
/// * [distanceM] - Ke posisi live, atau ke tempat tersimpan terdekat; `null` tanpa `lat`/`lng` atau tanpa titik.
/// * [distanceLabel]
/// * [delivery]
/// * [completion]
/// * [contactAvailable] - Pedagang menampilkan kontak (`show_contact`). Nomor hanya lewat E33 (AT3-15).
/// * [spots]
/// * [timezone]
/// * [timezoneLabel]
@BuiltValue()
abstract class SellerDetail
    implements Built<SellerDetail, SellerDetailBuilder> {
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

  /// URL salinan publik foto lapak **640 px** (`media/stall/{acak}_640.jpg`, AT2-25, KPT-158). `null` bila salinan belum ada → ilustrasi gerobak umum (AT3-20).
  @BuiltValueField(wireName: r'stall_photo_url')
  String? get stallPhotoUrl;

  /// `null` bila tidak `LIVE` dan tidak punya tempat tersimpan.
  @BuiltValueField(wireName: r'presence')
  Presence? get presence;
  // enum presenceEnum {  LIVE,  USUAL,  };

  @BuiltValueField(wireName: r'selling_status')
  SellingStatus get sellingStatus;
  // enum sellingStatusEnum {  OFFLINE,  BERJUALAN,  ISTIRAHAT,  };

  @BuiltValueField(wireName: r'selling_status_label')
  String get sellingStatusLabel;

  @BuiltValueField(wireName: r'selling_mode')
  SellingMode? get sellingMode;
  // enum sellingModeEnum {  KELILING,  MANGKAL,  };

  @BuiltValueField(wireName: r'selling_mode_label')
  String? get sellingModeLabel;

  /// \"Sedang keliling\", \"Sedang mangkal di {tempat}\", \"Istirahat · belum menerima pesanan\", \"Tidak sedang berjualan\".
  @BuiltValueField(wireName: r'status_text')
  String get statusText;

  /// Posisi live (hanya `LIVE`); selain itu `null` — tempat ada di `spots`.
  @BuiltValueField(wireName: r'position')
  LatLng? get position;

  /// Ke posisi live, atau ke tempat tersimpan terdekat; `null` tanpa `lat`/`lng` atau tanpa titik.
  @BuiltValueField(wireName: r'distance_m')
  int? get distanceM;

  @BuiltValueField(wireName: r'distance_label')
  String? get distanceLabel;

  @BuiltValueField(wireName: r'delivery')
  SellerDelivery get delivery;

  @BuiltValueField(wireName: r'completion')
  Completion get completion;

  /// Pedagang menampilkan kontak (`show_contact`). Nomor hanya lewat E33 (AT3-15).
  @BuiltValueField(wireName: r'contact_available')
  bool get contactAvailable;

  @BuiltValueField(wireName: r'spots')
  BuiltList<SellerSpot> get spots;

  @BuiltValueField(wireName: r'timezone')
  TimezoneId get timezone;
  // enum timezoneEnum {  Asia/Jakarta,  Asia/Makassar,  Asia/Jayapura,  };

  @BuiltValueField(wireName: r'timezone_label')
  TimezoneLabel get timezoneLabel;
  // enum timezoneLabelEnum {  WIB,  WITA,  WIT,  };

  SellerDetail._();

  factory SellerDetail([void updates(SellerDetailBuilder b)]) = _$SellerDetail;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerDetailBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerDetail> get serializer => _$SellerDetailSerializer();
}

class _$SellerDetailSerializer implements PrimitiveSerializer<SellerDetail> {
  @override
  final Iterable<Type> types = const [SellerDetail, _$SellerDetail];

  @override
  final String wireName = r'SellerDetail';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerDetail object, {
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
    yield object.presence == null
        ? null
        : serializers.serialize(
            object.presence,
            specifiedType: const FullType.nullable(Presence),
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
    yield r'status_text';
    yield serializers.serialize(
      object.statusText,
      specifiedType: const FullType(String),
    );
    yield r'position';
    yield object.position == null
        ? null
        : serializers.serialize(
            object.position,
            specifiedType: const FullType.nullable(LatLng),
          );
    yield r'distance_m';
    yield object.distanceM == null
        ? null
        : serializers.serialize(
            object.distanceM,
            specifiedType: const FullType.nullable(int),
          );
    yield r'distance_label';
    yield object.distanceLabel == null
        ? null
        : serializers.serialize(
            object.distanceLabel,
            specifiedType: const FullType.nullable(String),
          );
    yield r'delivery';
    yield serializers.serialize(
      object.delivery,
      specifiedType: const FullType(SellerDelivery),
    );
    yield r'completion';
    yield serializers.serialize(
      object.completion,
      specifiedType: const FullType(Completion),
    );
    yield r'contact_available';
    yield serializers.serialize(
      object.contactAvailable,
      specifiedType: const FullType(bool),
    );
    yield r'spots';
    yield serializers.serialize(
      object.spots,
      specifiedType: const FullType(BuiltList, [FullType(SellerSpot)]),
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
    SellerDetail object, {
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
    required SellerDetailBuilder result,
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
            specifiedType: const FullType.nullable(Presence),
          ) as Presence?;
          if (valueDes == null) continue;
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
        case r'status_text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.statusText = valueDes;
          break;
        case r'position':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(LatLng),
          ) as LatLng?;
          if (valueDes == null) continue;
          result.position.replace(valueDes);
          break;
        case r'distance_m':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.distanceM = valueDes;
          break;
        case r'distance_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.distanceLabel = valueDes;
          break;
        case r'delivery':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellerDelivery),
          ) as SellerDelivery;
          result.delivery.replace(valueDes);
          break;
        case r'completion':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Completion),
          ) as Completion;
          result.completion.replace(valueDes);
          break;
        case r'contact_available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.contactAvailable = valueDes;
          break;
        case r'spots':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(SellerSpot)]),
          ) as BuiltList<SellerSpot>;
          result.spots.replace(valueDes);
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
  SellerDetail deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerDetailBuilder();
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

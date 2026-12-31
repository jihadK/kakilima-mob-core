//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/status_reason.dart';
import 'package:kakilima_api/src/model/timezone_label.dart';
import 'package:kakilima_api/src/model/registration_channel.dart';
import 'package:kakilima_api/src/model/seller_type.dart';
import 'package:kakilima_api/src/model/selling_status.dart';
import 'package:kakilima_api/src/model/category_ref.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:kakilima_api/src/model/verification_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_summary.g.dart';

/// SellerSummary
///
/// Properties:
/// * [id]
/// * [businessName]
/// * [category]
/// * [sellerType]
/// * [sellerTypeLabel] - Keliling / Mangkal / Keliling & Mangkal.
/// * [registrationChannel]
/// * [verificationStatus]
/// * [verificationLabel]
/// * [statusReason] - Terisi untuk DITOLAK / NONAKTIF.
/// * [sellingStatus]
/// * [canStartSelling]
/// * [showWelcome] - Tampilkan kartu \"Lapak Anda sudah siap\" (AT-22).
/// * [stallPhotoUrl]
/// * [timezone]
/// * [timezoneLabel]
/// * [showContact]
/// * [deliveryEnabled]
/// * [deliveryAvailableNow]
@BuiltValue()
abstract class SellerSummary
    implements Built<SellerSummary, SellerSummaryBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'business_name')
  String get businessName;

  @BuiltValueField(wireName: r'category')
  CategoryRef get category;

  @BuiltValueField(wireName: r'seller_type')
  SellerType get sellerType;
  // enum sellerTypeEnum {  KELILING,  MANGKAL,  KEDUANYA,  };

  /// Keliling / Mangkal / Keliling & Mangkal.
  @BuiltValueField(wireName: r'seller_type_label')
  String get sellerTypeLabel;

  @BuiltValueField(wireName: r'registration_channel')
  RegistrationChannel get registrationChannel;
  // enum registrationChannelEnum {  ADMIN,  MANDIRI,  };

  @BuiltValueField(wireName: r'verification_status')
  VerificationStatus get verificationStatus;
  // enum verificationStatusEnum {  MENUNGGU_VERIFIKASI,  TERVERIFIKASI,  DITOLAK,  NONAKTIF,  };

  @BuiltValueField(wireName: r'verification_label')
  String get verificationLabel;

  /// Terisi untuk DITOLAK / NONAKTIF.
  @BuiltValueField(wireName: r'status_reason')
  StatusReason? get statusReason;

  @BuiltValueField(wireName: r'selling_status')
  SellingStatus get sellingStatus;
  // enum sellingStatusEnum {  OFFLINE,  BERJUALAN,  ISTIRAHAT,  };

  @BuiltValueField(wireName: r'can_start_selling')
  bool get canStartSelling;

  /// Tampilkan kartu \"Lapak Anda sudah siap\" (AT-22).
  @BuiltValueField(wireName: r'show_welcome')
  bool get showWelcome;

  @BuiltValueField(wireName: r'stall_photo_url')
  String get stallPhotoUrl;

  @BuiltValueField(wireName: r'timezone')
  TimezoneId get timezone;
  // enum timezoneEnum {  Asia/Jakarta,  Asia/Makassar,  Asia/Jayapura,  };

  @BuiltValueField(wireName: r'timezone_label')
  TimezoneLabel get timezoneLabel;
  // enum timezoneLabelEnum {  WIB,  WITA,  WIT,  };

  @BuiltValueField(wireName: r'show_contact')
  bool get showContact;

  @BuiltValueField(wireName: r'delivery_enabled')
  bool get deliveryEnabled;

  @BuiltValueField(wireName: r'delivery_available_now')
  bool get deliveryAvailableNow;

  SellerSummary._();

  factory SellerSummary([void updates(SellerSummaryBuilder b)]) =
      _$SellerSummary;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerSummaryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerSummary> get serializer =>
      _$SellerSummarySerializer();
}

class _$SellerSummarySerializer implements PrimitiveSerializer<SellerSummary> {
  @override
  final Iterable<Type> types = const [SellerSummary, _$SellerSummary];

  @override
  final String wireName = r'SellerSummary';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerSummary object, {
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
    yield r'registration_channel';
    yield serializers.serialize(
      object.registrationChannel,
      specifiedType: const FullType(RegistrationChannel),
    );
    yield r'verification_status';
    yield serializers.serialize(
      object.verificationStatus,
      specifiedType: const FullType(VerificationStatus),
    );
    yield r'verification_label';
    yield serializers.serialize(
      object.verificationLabel,
      specifiedType: const FullType(String),
    );
    yield r'status_reason';
    yield object.statusReason == null
        ? null
        : serializers.serialize(
            object.statusReason,
            specifiedType: const FullType.nullable(StatusReason),
          );
    yield r'selling_status';
    yield serializers.serialize(
      object.sellingStatus,
      specifiedType: const FullType(SellingStatus),
    );
    yield r'can_start_selling';
    yield serializers.serialize(
      object.canStartSelling,
      specifiedType: const FullType(bool),
    );
    yield r'show_welcome';
    yield serializers.serialize(
      object.showWelcome,
      specifiedType: const FullType(bool),
    );
    yield r'stall_photo_url';
    yield serializers.serialize(
      object.stallPhotoUrl,
      specifiedType: const FullType(String),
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
    yield r'show_contact';
    yield serializers.serialize(
      object.showContact,
      specifiedType: const FullType(bool),
    );
    yield r'delivery_enabled';
    yield serializers.serialize(
      object.deliveryEnabled,
      specifiedType: const FullType(bool),
    );
    yield r'delivery_available_now';
    yield serializers.serialize(
      object.deliveryAvailableNow,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerSummary object, {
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
    required SellerSummaryBuilder result,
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
        case r'registration_channel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RegistrationChannel),
          ) as RegistrationChannel;
          result.registrationChannel = valueDes;
          break;
        case r'verification_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(VerificationStatus),
          ) as VerificationStatus;
          result.verificationStatus = valueDes;
          break;
        case r'verification_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.verificationLabel = valueDes;
          break;
        case r'status_reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(StatusReason),
          ) as StatusReason?;
          if (valueDes == null) continue;
          result.statusReason.replace(valueDes);
          break;
        case r'selling_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellingStatus),
          ) as SellingStatus;
          result.sellingStatus = valueDes;
          break;
        case r'can_start_selling':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.canStartSelling = valueDes;
          break;
        case r'show_welcome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.showWelcome = valueDes;
          break;
        case r'stall_photo_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.stallPhotoUrl = valueDes;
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
        case r'show_contact':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.showContact = valueDes;
          break;
        case r'delivery_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.deliveryEnabled = valueDes;
          break;
        case r'delivery_available_now':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.deliveryAvailableNow = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SellerSummary deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerSummaryBuilder();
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

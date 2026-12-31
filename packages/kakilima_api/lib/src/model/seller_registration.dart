//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/status_reason.dart';
import 'package:kakilima_api/src/model/timezone_label.dart';
import 'package:kakilima_api/src/model/registration_channel.dart';
import 'package:kakilima_api/src/model/seller_type.dart';
import 'package:kakilima_api/src/model/category_ref.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:kakilima_api/src/model/verification_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_registration.g.dart';

/// SellerRegistration
///
/// Properties:
/// * [sellerId]
/// * [businessName]
/// * [category]
/// * [sellerType]
/// * [sellerTypeLabel]
/// * [stallPhotoUrl]
/// * [hasKtpPhoto] - Foto KTP sendiri tidak pernah dikirim ke app.
/// * [registrationChannel]
/// * [verificationStatus]
/// * [verificationLabel]
/// * [statusReason]
/// * [submittedAt] - Waktu (ulang) diajukan, offset zona lapak; `null` untuk jalur A.
/// * [timezone]
/// * [timezoneLabel]
@BuiltValue()
abstract class SellerRegistration
    implements Built<SellerRegistration, SellerRegistrationBuilder> {
  @BuiltValueField(wireName: r'seller_id')
  int get sellerId;

  @BuiltValueField(wireName: r'business_name')
  String get businessName;

  @BuiltValueField(wireName: r'category')
  CategoryRef get category;

  @BuiltValueField(wireName: r'seller_type')
  SellerType get sellerType;
  // enum sellerTypeEnum {  KELILING,  MANGKAL,  KEDUANYA,  };

  @BuiltValueField(wireName: r'seller_type_label')
  String get sellerTypeLabel;

  @BuiltValueField(wireName: r'stall_photo_url')
  String get stallPhotoUrl;

  /// Foto KTP sendiri tidak pernah dikirim ke app.
  @BuiltValueField(wireName: r'has_ktp_photo')
  bool get hasKtpPhoto;

  @BuiltValueField(wireName: r'registration_channel')
  RegistrationChannel get registrationChannel;
  // enum registrationChannelEnum {  ADMIN,  MANDIRI,  };

  @BuiltValueField(wireName: r'verification_status')
  VerificationStatus get verificationStatus;
  // enum verificationStatusEnum {  MENUNGGU_VERIFIKASI,  TERVERIFIKASI,  DITOLAK,  NONAKTIF,  };

  @BuiltValueField(wireName: r'verification_label')
  String get verificationLabel;

  @BuiltValueField(wireName: r'status_reason')
  StatusReason? get statusReason;

  /// Waktu (ulang) diajukan, offset zona lapak; `null` untuk jalur A.
  @BuiltValueField(wireName: r'submitted_at')
  DateTime? get submittedAt;

  @BuiltValueField(wireName: r'timezone')
  TimezoneId get timezone;
  // enum timezoneEnum {  Asia/Jakarta,  Asia/Makassar,  Asia/Jayapura,  };

  @BuiltValueField(wireName: r'timezone_label')
  TimezoneLabel get timezoneLabel;
  // enum timezoneLabelEnum {  WIB,  WITA,  WIT,  };

  SellerRegistration._();

  factory SellerRegistration([void updates(SellerRegistrationBuilder b)]) =
      _$SellerRegistration;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerRegistrationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerRegistration> get serializer =>
      _$SellerRegistrationSerializer();
}

class _$SellerRegistrationSerializer
    implements PrimitiveSerializer<SellerRegistration> {
  @override
  final Iterable<Type> types = const [SellerRegistration, _$SellerRegistration];

  @override
  final String wireName = r'SellerRegistration';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerRegistration object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'seller_id';
    yield serializers.serialize(
      object.sellerId,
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
    yield r'stall_photo_url';
    yield serializers.serialize(
      object.stallPhotoUrl,
      specifiedType: const FullType(String),
    );
    yield r'has_ktp_photo';
    yield serializers.serialize(
      object.hasKtpPhoto,
      specifiedType: const FullType(bool),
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
    yield r'submitted_at';
    yield object.submittedAt == null
        ? null
        : serializers.serialize(
            object.submittedAt,
            specifiedType: const FullType.nullable(DateTime),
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
    SellerRegistration object, {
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
    required SellerRegistrationBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'seller_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.sellerId = valueDes;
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
        case r'stall_photo_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.stallPhotoUrl = valueDes;
          break;
        case r'has_ktp_photo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.hasKtpPhoto = valueDes;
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
        case r'submitted_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.submittedAt = valueDes;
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
  SellerRegistration deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerRegistrationBuilder();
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

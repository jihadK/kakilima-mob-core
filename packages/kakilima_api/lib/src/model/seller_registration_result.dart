//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/verification_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_registration_result.g.dart';

/// SellerRegistrationResult
///
/// Properties:
/// * [sellerId]
/// * [verificationStatus]
/// * [verificationLabel]
/// * [message]
@BuiltValue()
abstract class SellerRegistrationResult
    implements
        Built<SellerRegistrationResult, SellerRegistrationResultBuilder> {
  @BuiltValueField(wireName: r'seller_id')
  int get sellerId;

  @BuiltValueField(wireName: r'verification_status')
  VerificationStatus get verificationStatus;
  // enum verificationStatusEnum {  MENUNGGU_VERIFIKASI,  TERVERIFIKASI,  DITOLAK,  NONAKTIF,  };

  @BuiltValueField(wireName: r'verification_label')
  String get verificationLabel;

  @BuiltValueField(wireName: r'message')
  String get message;

  SellerRegistrationResult._();

  factory SellerRegistrationResult(
          [void updates(SellerRegistrationResultBuilder b)]) =
      _$SellerRegistrationResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerRegistrationResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerRegistrationResult> get serializer =>
      _$SellerRegistrationResultSerializer();
}

class _$SellerRegistrationResultSerializer
    implements PrimitiveSerializer<SellerRegistrationResult> {
  @override
  final Iterable<Type> types = const [
    SellerRegistrationResult,
    _$SellerRegistrationResult
  ];

  @override
  final String wireName = r'SellerRegistrationResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerRegistrationResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'seller_id';
    yield serializers.serialize(
      object.sellerId,
      specifiedType: const FullType(int),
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
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerRegistrationResult object, {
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
    required SellerRegistrationResultBuilder result,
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
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SellerRegistrationResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerRegistrationResultBuilder();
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

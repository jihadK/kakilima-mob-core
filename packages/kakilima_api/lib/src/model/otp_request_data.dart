//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/otp_channel.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'otp_request_data.g.dart';

/// OtpRequestData
///
/// Properties:
/// * [phone] - Nomor E.164 hasil normalisasi.
/// * [channel]
/// * [expiresIn] - Detik sampai kode kedaluwarsa (`otp.berlaku_menit` × 60).
/// * [resendIn] - Detik sampai boleh minta kode lagi (`otp.jeda_kirim_ulang_detik`).
/// * [codeLength]
@BuiltValue()
abstract class OtpRequestData
    implements Built<OtpRequestData, OtpRequestDataBuilder> {
  /// Nomor E.164 hasil normalisasi.
  @BuiltValueField(wireName: r'phone')
  String get phone;

  @BuiltValueField(wireName: r'channel')
  OtpChannel get channel;
  // enum channelEnum {  WHATSAPP,  SMS,  LOG,  };

  /// Detik sampai kode kedaluwarsa (`otp.berlaku_menit` × 60).
  @BuiltValueField(wireName: r'expires_in')
  int get expiresIn;

  /// Detik sampai boleh minta kode lagi (`otp.jeda_kirim_ulang_detik`).
  @BuiltValueField(wireName: r'resend_in')
  int get resendIn;

  @BuiltValueField(wireName: r'code_length')
  OtpRequestDataCodeLengthEnum get codeLength;
  // enum codeLengthEnum {  6,  };

  OtpRequestData._();

  factory OtpRequestData([void updates(OtpRequestDataBuilder b)]) =
      _$OtpRequestData;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OtpRequestDataBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OtpRequestData> get serializer =>
      _$OtpRequestDataSerializer();
}

class _$OtpRequestDataSerializer
    implements PrimitiveSerializer<OtpRequestData> {
  @override
  final Iterable<Type> types = const [OtpRequestData, _$OtpRequestData];

  @override
  final String wireName = r'OtpRequestData';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OtpRequestData object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'phone';
    yield serializers.serialize(
      object.phone,
      specifiedType: const FullType(String),
    );
    yield r'channel';
    yield serializers.serialize(
      object.channel,
      specifiedType: const FullType(OtpChannel),
    );
    yield r'expires_in';
    yield serializers.serialize(
      object.expiresIn,
      specifiedType: const FullType(int),
    );
    yield r'resend_in';
    yield serializers.serialize(
      object.resendIn,
      specifiedType: const FullType(int),
    );
    yield r'code_length';
    yield serializers.serialize(
      object.codeLength,
      specifiedType: const FullType(OtpRequestDataCodeLengthEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OtpRequestData object, {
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
    required OtpRequestDataBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'phone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.phone = valueDes;
          break;
        case r'channel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OtpChannel),
          ) as OtpChannel;
          result.channel = valueDes;
          break;
        case r'expires_in':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expiresIn = valueDes;
          break;
        case r'resend_in':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.resendIn = valueDes;
          break;
        case r'code_length':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OtpRequestDataCodeLengthEnum),
          ) as OtpRequestDataCodeLengthEnum;
          result.codeLength = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OtpRequestData deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OtpRequestDataBuilder();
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

class OtpRequestDataCodeLengthEnum extends EnumClass {
  @BuiltValueEnumConst(wireNumber: 6)
  static const OtpRequestDataCodeLengthEnum number6 =
      _$otpRequestDataCodeLengthEnum_number6;
  @BuiltValueEnumConst(wireNumber: 11184809, fallback: true)
  static const OtpRequestDataCodeLengthEnum unknownDefaultOpenApi =
      _$otpRequestDataCodeLengthEnum_unknownDefaultOpenApi;

  static Serializer<OtpRequestDataCodeLengthEnum> get serializer =>
      _$otpRequestDataCodeLengthEnumSerializer;

  const OtpRequestDataCodeLengthEnum._(String name) : super(name);

  static BuiltSet<OtpRequestDataCodeLengthEnum> get values =>
      _$otpRequestDataCodeLengthEnumValues;
  static OtpRequestDataCodeLengthEnum valueOf(String name) =>
      _$otpRequestDataCodeLengthEnumValueOf(name);
}

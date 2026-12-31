//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/app_id.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'otp_request_body.g.dart';

/// OtpRequestBody
///
/// Properties:
/// * [phone] - Nomor HP seperti diketik (`0812-3456-7890`, `+6281234567890`, …).
/// * [app]
/// * [channel] - Isi `SMS` untuk tombol \"Kirim lewat SMS\". Kosong = WhatsApp lalu cadangan SMS.
@BuiltValue()
abstract class OtpRequestBody
    implements Built<OtpRequestBody, OtpRequestBodyBuilder> {
  /// Nomor HP seperti diketik (`0812-3456-7890`, `+6281234567890`, …).
  @BuiltValueField(wireName: r'phone')
  String get phone;

  @BuiltValueField(wireName: r'app')
  AppId get app;
  // enum appEnum {  CUSTOMER,  MERCHANT,  };

  /// Isi `SMS` untuk tombol \"Kirim lewat SMS\". Kosong = WhatsApp lalu cadangan SMS.
  @BuiltValueField(wireName: r'channel')
  OtpRequestBodyChannelEnum? get channel;
  // enum channelEnum {  SMS,  };

  OtpRequestBody._();

  factory OtpRequestBody([void updates(OtpRequestBodyBuilder b)]) =
      _$OtpRequestBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OtpRequestBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OtpRequestBody> get serializer =>
      _$OtpRequestBodySerializer();
}

class _$OtpRequestBodySerializer
    implements PrimitiveSerializer<OtpRequestBody> {
  @override
  final Iterable<Type> types = const [OtpRequestBody, _$OtpRequestBody];

  @override
  final String wireName = r'OtpRequestBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OtpRequestBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'phone';
    yield serializers.serialize(
      object.phone,
      specifiedType: const FullType(String),
    );
    yield r'app';
    yield serializers.serialize(
      object.app,
      specifiedType: const FullType(AppId),
    );
    if (object.channel != null) {
      yield r'channel';
      yield serializers.serialize(
        object.channel,
        specifiedType: const FullType(OtpRequestBodyChannelEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    OtpRequestBody object, {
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
    required OtpRequestBodyBuilder result,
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
        case r'app':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AppId),
          ) as AppId;
          result.app = valueDes;
          break;
        case r'channel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(OtpRequestBodyChannelEnum),
          ) as OtpRequestBodyChannelEnum?;
          if (valueDes == null) continue;
          result.channel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OtpRequestBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OtpRequestBodyBuilder();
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

/// Isi `SMS` untuk tombol \"Kirim lewat SMS\". Kosong = WhatsApp lalu cadangan SMS.
class OtpRequestBodyChannelEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SMS')
  static const OtpRequestBodyChannelEnum SMS = _$otpRequestBodyChannelEnum_SMS;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const OtpRequestBodyChannelEnum unknownDefaultOpenApi =
      _$otpRequestBodyChannelEnum_unknownDefaultOpenApi;

  static Serializer<OtpRequestBodyChannelEnum> get serializer =>
      _$otpRequestBodyChannelEnumSerializer;

  const OtpRequestBodyChannelEnum._(String name) : super(name);

  static BuiltSet<OtpRequestBodyChannelEnum> get values =>
      _$otpRequestBodyChannelEnumValues;
  static OtpRequestBodyChannelEnum valueOf(String name) =>
      _$otpRequestBodyChannelEnumValueOf(name);
}

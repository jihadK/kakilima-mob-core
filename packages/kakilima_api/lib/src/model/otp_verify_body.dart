//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/app_id.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'otp_verify_body.g.dart';

/// OtpVerifyBody
///
/// Properties:
/// * [phone] - Nomor yang sama dengan E01 (boleh format apa pun yang diterima E01).
/// * [code] - 6 digit. Isian yang bukan 6 digit dijawab `OTP_SALAH`.
/// * [deviceName] - Nama HP untuk daftar perangkat login (W07). Kosong = \"HP tanpa nama\".
/// * [app]
@BuiltValue()
abstract class OtpVerifyBody
    implements Built<OtpVerifyBody, OtpVerifyBodyBuilder> {
  /// Nomor yang sama dengan E01 (boleh format apa pun yang diterima E01).
  @BuiltValueField(wireName: r'phone')
  String get phone;

  /// 6 digit. Isian yang bukan 6 digit dijawab `OTP_SALAH`.
  @BuiltValueField(wireName: r'code')
  String get code;

  /// Nama HP untuk daftar perangkat login (W07). Kosong = \"HP tanpa nama\".
  @BuiltValueField(wireName: r'device_name')
  String? get deviceName;

  @BuiltValueField(wireName: r'app')
  AppId get app;
  // enum appEnum {  CUSTOMER,  MERCHANT,  };

  OtpVerifyBody._();

  factory OtpVerifyBody([void updates(OtpVerifyBodyBuilder b)]) =
      _$OtpVerifyBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OtpVerifyBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OtpVerifyBody> get serializer =>
      _$OtpVerifyBodySerializer();
}

class _$OtpVerifyBodySerializer implements PrimitiveSerializer<OtpVerifyBody> {
  @override
  final Iterable<Type> types = const [OtpVerifyBody, _$OtpVerifyBody];

  @override
  final String wireName = r'OtpVerifyBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OtpVerifyBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'phone';
    yield serializers.serialize(
      object.phone,
      specifiedType: const FullType(String),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    if (object.deviceName != null) {
      yield r'device_name';
      yield serializers.serialize(
        object.deviceName,
        specifiedType: const FullType(String),
      );
    }
    yield r'app';
    yield serializers.serialize(
      object.app,
      specifiedType: const FullType(AppId),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OtpVerifyBody object, {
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
    required OtpVerifyBodyBuilder result,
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
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'device_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.deviceName = valueDes;
          break;
        case r'app':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AppId),
          ) as AppId;
          result.app = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OtpVerifyBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OtpVerifyBodyBuilder();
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

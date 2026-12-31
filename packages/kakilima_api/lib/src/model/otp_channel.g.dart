// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_channel.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const OtpChannel _$WHATSAPP = const OtpChannel._('WHATSAPP');
const OtpChannel _$SMS = const OtpChannel._('SMS');
const OtpChannel _$LOG = const OtpChannel._('LOG');
const OtpChannel _$unknownDefaultOpenApi =
    const OtpChannel._('unknownDefaultOpenApi');

OtpChannel _$valueOf(String name) {
  switch (name) {
    case 'WHATSAPP':
      return _$WHATSAPP;
    case 'SMS':
      return _$SMS;
    case 'LOG':
      return _$LOG;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<OtpChannel> _$values = BuiltSet<OtpChannel>(const <OtpChannel>[
  _$WHATSAPP,
  _$SMS,
  _$LOG,
  _$unknownDefaultOpenApi,
]);

class _$OtpChannelMeta {
  const _$OtpChannelMeta();
  OtpChannel get WHATSAPP => _$WHATSAPP;
  OtpChannel get SMS => _$SMS;
  OtpChannel get LOG => _$LOG;
  OtpChannel get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  OtpChannel valueOf(String name) => _$valueOf(name);
  BuiltSet<OtpChannel> get values => _$values;
}

abstract class _$OtpChannelMixin {
  // ignore: non_constant_identifier_names
  _$OtpChannelMeta get OtpChannel => const _$OtpChannelMeta();
}

Serializer<OtpChannel> _$otpChannelSerializer = _$OtpChannelSerializer();

class _$OtpChannelSerializer implements PrimitiveSerializer<OtpChannel> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'WHATSAPP': 'WHATSAPP',
    'SMS': 'SMS',
    'LOG': 'LOG',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'WHATSAPP': 'WHATSAPP',
    'SMS': 'SMS',
    'LOG': 'LOG',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[OtpChannel];
  @override
  final String wireName = 'OtpChannel';

  @override
  Object serialize(Serializers serializers, OtpChannel object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  OtpChannel deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      OtpChannel.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

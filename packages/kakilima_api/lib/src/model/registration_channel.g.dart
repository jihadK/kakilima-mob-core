// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_channel.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RegistrationChannel _$ADMIN = const RegistrationChannel._('ADMIN');
const RegistrationChannel _$MANDIRI = const RegistrationChannel._('MANDIRI');
const RegistrationChannel _$unknownDefaultOpenApi =
    const RegistrationChannel._('unknownDefaultOpenApi');

RegistrationChannel _$valueOf(String name) {
  switch (name) {
    case 'ADMIN':
      return _$ADMIN;
    case 'MANDIRI':
      return _$MANDIRI;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<RegistrationChannel> _$values =
    BuiltSet<RegistrationChannel>(const <RegistrationChannel>[
  _$ADMIN,
  _$MANDIRI,
  _$unknownDefaultOpenApi,
]);

class _$RegistrationChannelMeta {
  const _$RegistrationChannelMeta();
  RegistrationChannel get ADMIN => _$ADMIN;
  RegistrationChannel get MANDIRI => _$MANDIRI;
  RegistrationChannel get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  RegistrationChannel valueOf(String name) => _$valueOf(name);
  BuiltSet<RegistrationChannel> get values => _$values;
}

abstract class _$RegistrationChannelMixin {
  // ignore: non_constant_identifier_names
  _$RegistrationChannelMeta get RegistrationChannel =>
      const _$RegistrationChannelMeta();
}

Serializer<RegistrationChannel> _$registrationChannelSerializer =
    _$RegistrationChannelSerializer();

class _$RegistrationChannelSerializer
    implements PrimitiveSerializer<RegistrationChannel> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ADMIN': 'ADMIN',
    'MANDIRI': 'MANDIRI',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ADMIN': 'ADMIN',
    'MANDIRI': 'MANDIRI',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[RegistrationChannel];
  @override
  final String wireName = 'RegistrationChannel';

  @override
  Object serialize(Serializers serializers, RegistrationChannel object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RegistrationChannel deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RegistrationChannel.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timezone_id.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TimezoneId _$asiaSlashJakarta = const TimezoneId._('asiaSlashJakarta');
const TimezoneId _$asiaSlashMakassar = const TimezoneId._('asiaSlashMakassar');
const TimezoneId _$asiaSlashJayapura = const TimezoneId._('asiaSlashJayapura');
const TimezoneId _$unknownDefaultOpenApi =
    const TimezoneId._('unknownDefaultOpenApi');

TimezoneId _$valueOf(String name) {
  switch (name) {
    case 'asiaSlashJakarta':
      return _$asiaSlashJakarta;
    case 'asiaSlashMakassar':
      return _$asiaSlashMakassar;
    case 'asiaSlashJayapura':
      return _$asiaSlashJayapura;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<TimezoneId> _$values = BuiltSet<TimezoneId>(const <TimezoneId>[
  _$asiaSlashJakarta,
  _$asiaSlashMakassar,
  _$asiaSlashJayapura,
  _$unknownDefaultOpenApi,
]);

class _$TimezoneIdMeta {
  const _$TimezoneIdMeta();
  TimezoneId get asiaSlashJakarta => _$asiaSlashJakarta;
  TimezoneId get asiaSlashMakassar => _$asiaSlashMakassar;
  TimezoneId get asiaSlashJayapura => _$asiaSlashJayapura;
  TimezoneId get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  TimezoneId valueOf(String name) => _$valueOf(name);
  BuiltSet<TimezoneId> get values => _$values;
}

abstract class _$TimezoneIdMixin {
  // ignore: non_constant_identifier_names
  _$TimezoneIdMeta get TimezoneId => const _$TimezoneIdMeta();
}

Serializer<TimezoneId> _$timezoneIdSerializer = _$TimezoneIdSerializer();

class _$TimezoneIdSerializer implements PrimitiveSerializer<TimezoneId> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'asiaSlashJakarta': 'Asia/Jakarta',
    'asiaSlashMakassar': 'Asia/Makassar',
    'asiaSlashJayapura': 'Asia/Jayapura',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'Asia/Jakarta': 'asiaSlashJakarta',
    'Asia/Makassar': 'asiaSlashMakassar',
    'Asia/Jayapura': 'asiaSlashJayapura',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[TimezoneId];
  @override
  final String wireName = 'TimezoneId';

  @override
  Object serialize(Serializers serializers, TimezoneId object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TimezoneId deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TimezoneId.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

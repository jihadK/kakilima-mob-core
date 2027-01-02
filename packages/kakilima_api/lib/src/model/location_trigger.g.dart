// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_trigger.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LocationTrigger _$GPS_BERKALA = const LocationTrigger._('GPS_BERKALA');
const LocationTrigger _$MANUAL = const LocationTrigger._('MANUAL');
const LocationTrigger _$GEOFENCE_KELUAR =
    const LocationTrigger._('GEOFENCE_KELUAR');
const LocationTrigger _$GEOFENCE_MASUK =
    const LocationTrigger._('GEOFENCE_MASUK');
const LocationTrigger _$APP_DIBUKA = const LocationTrigger._('APP_DIBUKA');
const LocationTrigger _$unknownDefaultOpenApi =
    const LocationTrigger._('unknownDefaultOpenApi');

LocationTrigger _$valueOf(String name) {
  switch (name) {
    case 'GPS_BERKALA':
      return _$GPS_BERKALA;
    case 'MANUAL':
      return _$MANUAL;
    case 'GEOFENCE_KELUAR':
      return _$GEOFENCE_KELUAR;
    case 'GEOFENCE_MASUK':
      return _$GEOFENCE_MASUK;
    case 'APP_DIBUKA':
      return _$APP_DIBUKA;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<LocationTrigger> _$values =
    BuiltSet<LocationTrigger>(const <LocationTrigger>[
  _$GPS_BERKALA,
  _$MANUAL,
  _$GEOFENCE_KELUAR,
  _$GEOFENCE_MASUK,
  _$APP_DIBUKA,
  _$unknownDefaultOpenApi,
]);

class _$LocationTriggerMeta {
  const _$LocationTriggerMeta();
  LocationTrigger get GPS_BERKALA => _$GPS_BERKALA;
  LocationTrigger get MANUAL => _$MANUAL;
  LocationTrigger get GEOFENCE_KELUAR => _$GEOFENCE_KELUAR;
  LocationTrigger get GEOFENCE_MASUK => _$GEOFENCE_MASUK;
  LocationTrigger get APP_DIBUKA => _$APP_DIBUKA;
  LocationTrigger get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  LocationTrigger valueOf(String name) => _$valueOf(name);
  BuiltSet<LocationTrigger> get values => _$values;
}

abstract class _$LocationTriggerMixin {
  // ignore: non_constant_identifier_names
  _$LocationTriggerMeta get LocationTrigger => const _$LocationTriggerMeta();
}

Serializer<LocationTrigger> _$locationTriggerSerializer =
    _$LocationTriggerSerializer();

class _$LocationTriggerSerializer
    implements PrimitiveSerializer<LocationTrigger> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'GPS_BERKALA': 'GPS_BERKALA',
    'MANUAL': 'MANUAL',
    'GEOFENCE_KELUAR': 'GEOFENCE_KELUAR',
    'GEOFENCE_MASUK': 'GEOFENCE_MASUK',
    'APP_DIBUKA': 'APP_DIBUKA',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'GPS_BERKALA': 'GPS_BERKALA',
    'MANUAL': 'MANUAL',
    'GEOFENCE_KELUAR': 'GEOFENCE_KELUAR',
    'GEOFENCE_MASUK': 'GEOFENCE_MASUK',
    'APP_DIBUKA': 'APP_DIBUKA',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[LocationTrigger];
  @override
  final String wireName = 'LocationTrigger';

  @override
  Object serialize(Serializers serializers, LocationTrigger object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  LocationTrigger deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      LocationTrigger.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

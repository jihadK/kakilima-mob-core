//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'location_trigger.g.dart';

class LocationTrigger extends EnumClass {
  @BuiltValueEnumConst(wireName: r'GPS_BERKALA')
  static const LocationTrigger GPS_BERKALA = _$GPS_BERKALA;
  @BuiltValueEnumConst(wireName: r'MANUAL')
  static const LocationTrigger MANUAL = _$MANUAL;
  @BuiltValueEnumConst(wireName: r'GEOFENCE_KELUAR')
  static const LocationTrigger GEOFENCE_KELUAR = _$GEOFENCE_KELUAR;
  @BuiltValueEnumConst(wireName: r'GEOFENCE_MASUK')
  static const LocationTrigger GEOFENCE_MASUK = _$GEOFENCE_MASUK;
  @BuiltValueEnumConst(wireName: r'APP_DIBUKA')
  static const LocationTrigger APP_DIBUKA = _$APP_DIBUKA;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const LocationTrigger unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<LocationTrigger> get serializer =>
      _$locationTriggerSerializer;

  const LocationTrigger._(String name) : super(name);

  static BuiltSet<LocationTrigger> get values => _$values;
  static LocationTrigger valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class LocationTriggerMixin = Object with _$LocationTriggerMixin;

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'timezone_label.g.dart';

class TimezoneLabel extends EnumClass {
  @BuiltValueEnumConst(wireName: r'WIB')
  static const TimezoneLabel WIB = _$WIB;
  @BuiltValueEnumConst(wireName: r'WITA')
  static const TimezoneLabel WITA = _$WITA;
  @BuiltValueEnumConst(wireName: r'WIT')
  static const TimezoneLabel WIT = _$WIT;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const TimezoneLabel unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<TimezoneLabel> get serializer => _$timezoneLabelSerializer;

  const TimezoneLabel._(String name) : super(name);

  static BuiltSet<TimezoneLabel> get values => _$values;
  static TimezoneLabel valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class TimezoneLabelMixin = Object with _$TimezoneLabelMixin;

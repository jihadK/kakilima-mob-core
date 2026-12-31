//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'timezone_id.g.dart';

class TimezoneId extends EnumClass {
  @BuiltValueEnumConst(wireName: r'Asia/Jakarta')
  static const TimezoneId asiaSlashJakarta = _$asiaSlashJakarta;
  @BuiltValueEnumConst(wireName: r'Asia/Makassar')
  static const TimezoneId asiaSlashMakassar = _$asiaSlashMakassar;
  @BuiltValueEnumConst(wireName: r'Asia/Jayapura')
  static const TimezoneId asiaSlashJayapura = _$asiaSlashJayapura;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const TimezoneId unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<TimezoneId> get serializer => _$timezoneIdSerializer;

  const TimezoneId._(String name) : super(name);

  static BuiltSet<TimezoneId> get values => _$values;
  static TimezoneId valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class TimezoneIdMixin = Object with _$TimezoneIdMixin;

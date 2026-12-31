//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'selling_mode.g.dart';

/// Mode sesi berjalan (STATUS_FLOW §3.1); bukan status.
class SellingMode extends EnumClass {
  @BuiltValueEnumConst(wireName: r'KELILING')
  static const SellingMode KELILING = _$KELILING;
  @BuiltValueEnumConst(wireName: r'MANGKAL')
  static const SellingMode MANGKAL = _$MANGKAL;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const SellingMode unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<SellingMode> get serializer => _$sellingModeSerializer;

  const SellingMode._(String name) : super(name);

  static BuiltSet<SellingMode> get values => _$values;
  static SellingMode valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class SellingModeMixin = Object with _$SellingModeMixin;

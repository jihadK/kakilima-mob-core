//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'area_level.g.dart';

/// Tingkat wilayah hasil E19 (D-23). Kota/kabupaten & provinsi hanya menjadi teks induk di `label`.
class AreaLevel extends EnumClass {
  @BuiltValueEnumConst(wireName: r'KELURAHAN')
  static const AreaLevel KELURAHAN = _$KELURAHAN;
  @BuiltValueEnumConst(wireName: r'KECAMATAN')
  static const AreaLevel KECAMATAN = _$KECAMATAN;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const AreaLevel unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<AreaLevel> get serializer => _$areaLevelSerializer;

  const AreaLevel._(String name) : super(name);

  static BuiltSet<AreaLevel> get values => _$values;
  static AreaLevel valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AreaLevelMixin = Object with _$AreaLevelMixin;

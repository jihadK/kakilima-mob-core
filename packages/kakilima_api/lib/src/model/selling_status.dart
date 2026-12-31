//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'selling_status.g.dart';

class SellingStatus extends EnumClass {
  @BuiltValueEnumConst(wireName: r'OFFLINE')
  static const SellingStatus OFFLINE = _$OFFLINE;
  @BuiltValueEnumConst(wireName: r'BERJUALAN')
  static const SellingStatus BERJUALAN = _$BERJUALAN;
  @BuiltValueEnumConst(wireName: r'ISTIRAHAT')
  static const SellingStatus ISTIRAHAT = _$ISTIRAHAT;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const SellingStatus unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<SellingStatus> get serializer => _$sellingStatusSerializer;

  const SellingStatus._(String name) : super(name);

  static BuiltSet<SellingStatus> get values => _$values;
  static SellingStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class SellingStatusMixin = Object with _$SellingStatusMixin;

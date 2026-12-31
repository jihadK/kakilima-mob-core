//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_type.g.dart';

class SellerType extends EnumClass {
  @BuiltValueEnumConst(wireName: r'KELILING')
  static const SellerType KELILING = _$KELILING;
  @BuiltValueEnumConst(wireName: r'MANGKAL')
  static const SellerType MANGKAL = _$MANGKAL;
  @BuiltValueEnumConst(wireName: r'KEDUANYA')
  static const SellerType KEDUANYA = _$KEDUANYA;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const SellerType unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<SellerType> get serializer => _$sellerTypeSerializer;

  const SellerType._(String name) : super(name);

  static BuiltSet<SellerType> get values => _$values;
  static SellerType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class SellerTypeMixin = Object with _$SellerTypeMixin;

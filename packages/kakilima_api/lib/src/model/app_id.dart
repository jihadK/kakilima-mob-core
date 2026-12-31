//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'app_id.g.dart';

/// `CUSTOMER` = app Pembeli, `MERCHANT` = app Pedagang.
class AppId extends EnumClass {
  @BuiltValueEnumConst(wireName: r'CUSTOMER')
  static const AppId CUSTOMER = _$CUSTOMER;
  @BuiltValueEnumConst(wireName: r'MERCHANT')
  static const AppId MERCHANT = _$MERCHANT;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const AppId unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<AppId> get serializer => _$appIdSerializer;

  const AppId._(String name) : super(name);

  static BuiltSet<AppId> get values => _$values;
  static AppId valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AppIdMixin = Object with _$AppIdMixin;

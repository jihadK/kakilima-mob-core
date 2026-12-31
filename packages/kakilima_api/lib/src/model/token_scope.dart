//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'token_scope.g.dart';

class TokenScope extends EnumClass {
  @BuiltValueEnumConst(wireName: r'pembeli')
  static const TokenScope pembeli = _$pembeli;
  @BuiltValueEnumConst(wireName: r'pedagang')
  static const TokenScope pedagang = _$pedagang;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const TokenScope unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<TokenScope> get serializer => _$tokenScopeSerializer;

  const TokenScope._(String name) : super(name);

  static BuiltSet<TokenScope> get values => _$values;
  static TokenScope valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class TokenScopeMixin = Object with _$TokenScopeMixin;

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selling_mode.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SellingMode _$KELILING = const SellingMode._('KELILING');
const SellingMode _$MANGKAL = const SellingMode._('MANGKAL');
const SellingMode _$unknownDefaultOpenApi =
    const SellingMode._('unknownDefaultOpenApi');

SellingMode _$valueOf(String name) {
  switch (name) {
    case 'KELILING':
      return _$KELILING;
    case 'MANGKAL':
      return _$MANGKAL;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<SellingMode> _$values =
    BuiltSet<SellingMode>(const <SellingMode>[
  _$KELILING,
  _$MANGKAL,
  _$unknownDefaultOpenApi,
]);

class _$SellingModeMeta {
  const _$SellingModeMeta();
  SellingMode get KELILING => _$KELILING;
  SellingMode get MANGKAL => _$MANGKAL;
  SellingMode get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  SellingMode valueOf(String name) => _$valueOf(name);
  BuiltSet<SellingMode> get values => _$values;
}

abstract class _$SellingModeMixin {
  // ignore: non_constant_identifier_names
  _$SellingModeMeta get SellingMode => const _$SellingModeMeta();
}

Serializer<SellingMode> _$sellingModeSerializer = _$SellingModeSerializer();

class _$SellingModeSerializer implements PrimitiveSerializer<SellingMode> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'KELILING': 'KELILING',
    'MANGKAL': 'MANGKAL',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'KELILING': 'KELILING',
    'MANGKAL': 'MANGKAL',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[SellingMode];
  @override
  final String wireName = 'SellingMode';

  @override
  Object serialize(Serializers serializers, SellingMode object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SellingMode deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SellingMode.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

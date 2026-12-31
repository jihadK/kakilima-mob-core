// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SellerType _$KELILING = const SellerType._('KELILING');
const SellerType _$MANGKAL = const SellerType._('MANGKAL');
const SellerType _$KEDUANYA = const SellerType._('KEDUANYA');
const SellerType _$unknownDefaultOpenApi =
    const SellerType._('unknownDefaultOpenApi');

SellerType _$valueOf(String name) {
  switch (name) {
    case 'KELILING':
      return _$KELILING;
    case 'MANGKAL':
      return _$MANGKAL;
    case 'KEDUANYA':
      return _$KEDUANYA;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<SellerType> _$values = BuiltSet<SellerType>(const <SellerType>[
  _$KELILING,
  _$MANGKAL,
  _$KEDUANYA,
  _$unknownDefaultOpenApi,
]);

class _$SellerTypeMeta {
  const _$SellerTypeMeta();
  SellerType get KELILING => _$KELILING;
  SellerType get MANGKAL => _$MANGKAL;
  SellerType get KEDUANYA => _$KEDUANYA;
  SellerType get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  SellerType valueOf(String name) => _$valueOf(name);
  BuiltSet<SellerType> get values => _$values;
}

abstract class _$SellerTypeMixin {
  // ignore: non_constant_identifier_names
  _$SellerTypeMeta get SellerType => const _$SellerTypeMeta();
}

Serializer<SellerType> _$sellerTypeSerializer = _$SellerTypeSerializer();

class _$SellerTypeSerializer implements PrimitiveSerializer<SellerType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'KELILING': 'KELILING',
    'MANGKAL': 'MANGKAL',
    'KEDUANYA': 'KEDUANYA',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'KELILING': 'KELILING',
    'MANGKAL': 'MANGKAL',
    'KEDUANYA': 'KEDUANYA',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[SellerType];
  @override
  final String wireName = 'SellerType';

  @override
  Object serialize(Serializers serializers, SellerType object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SellerType deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SellerType.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

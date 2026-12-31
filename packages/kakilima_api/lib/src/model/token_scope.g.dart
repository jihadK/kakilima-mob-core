// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_scope.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TokenScope _$pembeli = const TokenScope._('pembeli');
const TokenScope _$pedagang = const TokenScope._('pedagang');
const TokenScope _$unknownDefaultOpenApi =
    const TokenScope._('unknownDefaultOpenApi');

TokenScope _$valueOf(String name) {
  switch (name) {
    case 'pembeli':
      return _$pembeli;
    case 'pedagang':
      return _$pedagang;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<TokenScope> _$values = BuiltSet<TokenScope>(const <TokenScope>[
  _$pembeli,
  _$pedagang,
  _$unknownDefaultOpenApi,
]);

class _$TokenScopeMeta {
  const _$TokenScopeMeta();
  TokenScope get pembeli => _$pembeli;
  TokenScope get pedagang => _$pedagang;
  TokenScope get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  TokenScope valueOf(String name) => _$valueOf(name);
  BuiltSet<TokenScope> get values => _$values;
}

abstract class _$TokenScopeMixin {
  // ignore: non_constant_identifier_names
  _$TokenScopeMeta get TokenScope => const _$TokenScopeMeta();
}

Serializer<TokenScope> _$tokenScopeSerializer = _$TokenScopeSerializer();

class _$TokenScopeSerializer implements PrimitiveSerializer<TokenScope> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pembeli': 'pembeli',
    'pedagang': 'pedagang',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'pembeli': 'pembeli',
    'pedagang': 'pedagang',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[TokenScope];
  @override
  final String wireName = 'TokenScope';

  @override
  Object serialize(Serializers serializers, TokenScope object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TokenScope deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TokenScope.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

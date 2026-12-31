// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_id.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AppId _$CUSTOMER = const AppId._('CUSTOMER');
const AppId _$MERCHANT = const AppId._('MERCHANT');
const AppId _$unknownDefaultOpenApi = const AppId._('unknownDefaultOpenApi');

AppId _$valueOf(String name) {
  switch (name) {
    case 'CUSTOMER':
      return _$CUSTOMER;
    case 'MERCHANT':
      return _$MERCHANT;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<AppId> _$values = BuiltSet<AppId>(const <AppId>[
  _$CUSTOMER,
  _$MERCHANT,
  _$unknownDefaultOpenApi,
]);

class _$AppIdMeta {
  const _$AppIdMeta();
  AppId get CUSTOMER => _$CUSTOMER;
  AppId get MERCHANT => _$MERCHANT;
  AppId get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  AppId valueOf(String name) => _$valueOf(name);
  BuiltSet<AppId> get values => _$values;
}

abstract class _$AppIdMixin {
  // ignore: non_constant_identifier_names
  _$AppIdMeta get AppId => const _$AppIdMeta();
}

Serializer<AppId> _$appIdSerializer = _$AppIdSerializer();

class _$AppIdSerializer implements PrimitiveSerializer<AppId> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'CUSTOMER': 'CUSTOMER',
    'MERCHANT': 'MERCHANT',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'CUSTOMER': 'CUSTOMER',
    'MERCHANT': 'MERCHANT',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[AppId];
  @override
  final String wireName = 'AppId';

  @override
  Object serialize(Serializers serializers, AppId object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AppId deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AppId.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

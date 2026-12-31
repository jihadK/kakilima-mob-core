// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selling_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SellingStatus _$OFFLINE = const SellingStatus._('OFFLINE');
const SellingStatus _$BERJUALAN = const SellingStatus._('BERJUALAN');
const SellingStatus _$ISTIRAHAT = const SellingStatus._('ISTIRAHAT');
const SellingStatus _$unknownDefaultOpenApi =
    const SellingStatus._('unknownDefaultOpenApi');

SellingStatus _$valueOf(String name) {
  switch (name) {
    case 'OFFLINE':
      return _$OFFLINE;
    case 'BERJUALAN':
      return _$BERJUALAN;
    case 'ISTIRAHAT':
      return _$ISTIRAHAT;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<SellingStatus> _$values =
    BuiltSet<SellingStatus>(const <SellingStatus>[
  _$OFFLINE,
  _$BERJUALAN,
  _$ISTIRAHAT,
  _$unknownDefaultOpenApi,
]);

class _$SellingStatusMeta {
  const _$SellingStatusMeta();
  SellingStatus get OFFLINE => _$OFFLINE;
  SellingStatus get BERJUALAN => _$BERJUALAN;
  SellingStatus get ISTIRAHAT => _$ISTIRAHAT;
  SellingStatus get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  SellingStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<SellingStatus> get values => _$values;
}

abstract class _$SellingStatusMixin {
  // ignore: non_constant_identifier_names
  _$SellingStatusMeta get SellingStatus => const _$SellingStatusMeta();
}

Serializer<SellingStatus> _$sellingStatusSerializer =
    _$SellingStatusSerializer();

class _$SellingStatusSerializer implements PrimitiveSerializer<SellingStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'OFFLINE': 'OFFLINE',
    'BERJUALAN': 'BERJUALAN',
    'ISTIRAHAT': 'ISTIRAHAT',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'OFFLINE': 'OFFLINE',
    'BERJUALAN': 'BERJUALAN',
    'ISTIRAHAT': 'ISTIRAHAT',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[SellingStatus];
  @override
  final String wireName = 'SellingStatus';

  @override
  Object serialize(Serializers serializers, SellingStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SellingStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SellingStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

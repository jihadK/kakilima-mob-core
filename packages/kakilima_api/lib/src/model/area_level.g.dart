// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_level.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AreaLevel _$KELURAHAN = const AreaLevel._('KELURAHAN');
const AreaLevel _$KECAMATAN = const AreaLevel._('KECAMATAN');
const AreaLevel _$unknownDefaultOpenApi =
    const AreaLevel._('unknownDefaultOpenApi');

AreaLevel _$valueOf(String name) {
  switch (name) {
    case 'KELURAHAN':
      return _$KELURAHAN;
    case 'KECAMATAN':
      return _$KECAMATAN;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<AreaLevel> _$values = BuiltSet<AreaLevel>(const <AreaLevel>[
  _$KELURAHAN,
  _$KECAMATAN,
  _$unknownDefaultOpenApi,
]);

class _$AreaLevelMeta {
  const _$AreaLevelMeta();
  AreaLevel get KELURAHAN => _$KELURAHAN;
  AreaLevel get KECAMATAN => _$KECAMATAN;
  AreaLevel get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  AreaLevel valueOf(String name) => _$valueOf(name);
  BuiltSet<AreaLevel> get values => _$values;
}

abstract class _$AreaLevelMixin {
  // ignore: non_constant_identifier_names
  _$AreaLevelMeta get AreaLevel => const _$AreaLevelMeta();
}

Serializer<AreaLevel> _$areaLevelSerializer = _$AreaLevelSerializer();

class _$AreaLevelSerializer implements PrimitiveSerializer<AreaLevel> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'KELURAHAN': 'KELURAHAN',
    'KECAMATAN': 'KECAMATAN',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'KELURAHAN': 'KELURAHAN',
    'KECAMATAN': 'KECAMATAN',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[AreaLevel];
  @override
  final String wireName = 'AreaLevel';

  @override
  Object serialize(Serializers serializers, AreaLevel object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AreaLevel deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AreaLevel.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

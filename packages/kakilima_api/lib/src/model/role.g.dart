// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const Role _$PEMBELI = const Role._('PEMBELI');
const Role _$PEDAGANG = const Role._('PEDAGANG');
const Role _$unknownDefaultOpenApi = const Role._('unknownDefaultOpenApi');

Role _$valueOf(String name) {
  switch (name) {
    case 'PEMBELI':
      return _$PEMBELI;
    case 'PEDAGANG':
      return _$PEDAGANG;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<Role> _$values = BuiltSet<Role>(const <Role>[
  _$PEMBELI,
  _$PEDAGANG,
  _$unknownDefaultOpenApi,
]);

class _$RoleMeta {
  const _$RoleMeta();
  Role get PEMBELI => _$PEMBELI;
  Role get PEDAGANG => _$PEDAGANG;
  Role get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  Role valueOf(String name) => _$valueOf(name);
  BuiltSet<Role> get values => _$values;
}

abstract class _$RoleMixin {
  // ignore: non_constant_identifier_names
  _$RoleMeta get Role => const _$RoleMeta();
}

Serializer<Role> _$roleSerializer = _$RoleSerializer();

class _$RoleSerializer implements PrimitiveSerializer<Role> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PEMBELI': 'PEMBELI',
    'PEDAGANG': 'PEDAGANG',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PEMBELI': 'PEMBELI',
    'PEDAGANG': 'PEDAGANG',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[Role];
  @override
  final String wireName = 'Role';

  @override
  Object serialize(Serializers serializers, Role object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  Role deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      Role.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

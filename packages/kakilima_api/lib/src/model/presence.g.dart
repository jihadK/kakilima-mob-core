// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presence.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const Presence _$LIVE = const Presence._('LIVE');
const Presence _$USUAL = const Presence._('USUAL');
const Presence _$unknownDefaultOpenApi =
    const Presence._('unknownDefaultOpenApi');

Presence _$valueOf(String name) {
  switch (name) {
    case 'LIVE':
      return _$LIVE;
    case 'USUAL':
      return _$USUAL;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<Presence> _$values = BuiltSet<Presence>(const <Presence>[
  _$LIVE,
  _$USUAL,
  _$unknownDefaultOpenApi,
]);

class _$PresenceMeta {
  const _$PresenceMeta();
  Presence get LIVE => _$LIVE;
  Presence get USUAL => _$USUAL;
  Presence get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  Presence valueOf(String name) => _$valueOf(name);
  BuiltSet<Presence> get values => _$values;
}

abstract class _$PresenceMixin {
  // ignore: non_constant_identifier_names
  _$PresenceMeta get Presence => const _$PresenceMeta();
}

Serializer<Presence> _$presenceSerializer = _$PresenceSerializer();

class _$PresenceSerializer implements PrimitiveSerializer<Presence> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'LIVE': 'LIVE',
    'USUAL': 'USUAL',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'LIVE': 'LIVE',
    'USUAL': 'USUAL',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[Presence];
  @override
  final String wireName = 'Presence';

  @override
  Object serialize(Serializers serializers, Presence object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  Presence deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      Presence.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

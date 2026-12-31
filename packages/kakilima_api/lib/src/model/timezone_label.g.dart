// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timezone_label.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TimezoneLabel _$WIB = const TimezoneLabel._('WIB');
const TimezoneLabel _$WITA = const TimezoneLabel._('WITA');
const TimezoneLabel _$WIT = const TimezoneLabel._('WIT');
const TimezoneLabel _$unknownDefaultOpenApi =
    const TimezoneLabel._('unknownDefaultOpenApi');

TimezoneLabel _$valueOf(String name) {
  switch (name) {
    case 'WIB':
      return _$WIB;
    case 'WITA':
      return _$WITA;
    case 'WIT':
      return _$WIT;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<TimezoneLabel> _$values =
    BuiltSet<TimezoneLabel>(const <TimezoneLabel>[
  _$WIB,
  _$WITA,
  _$WIT,
  _$unknownDefaultOpenApi,
]);

class _$TimezoneLabelMeta {
  const _$TimezoneLabelMeta();
  TimezoneLabel get WIB => _$WIB;
  TimezoneLabel get WITA => _$WITA;
  TimezoneLabel get WIT => _$WIT;
  TimezoneLabel get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  TimezoneLabel valueOf(String name) => _$valueOf(name);
  BuiltSet<TimezoneLabel> get values => _$values;
}

abstract class _$TimezoneLabelMixin {
  // ignore: non_constant_identifier_names
  _$TimezoneLabelMeta get TimezoneLabel => const _$TimezoneLabelMeta();
}

Serializer<TimezoneLabel> _$timezoneLabelSerializer =
    _$TimezoneLabelSerializer();

class _$TimezoneLabelSerializer implements PrimitiveSerializer<TimezoneLabel> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'WIB': 'WIB',
    'WITA': 'WITA',
    'WIT': 'WIT',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'WIB': 'WIB',
    'WITA': 'WITA',
    'WIT': 'WIT',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[TimezoneLabel];
  @override
  final String wireName = 'TimezoneLabel';

  @override
  Object serialize(Serializers serializers, TimezoneLabel object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TimezoneLabel deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TimezoneLabel.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

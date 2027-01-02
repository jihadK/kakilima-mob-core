// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'move_answer.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const MoveAnswer _$MANGKAL_DI_SINI = const MoveAnswer._('MANGKAL_DI_SINI');
const MoveAnswer _$KELILING = const MoveAnswer._('KELILING');
const MoveAnswer _$BERHENTI = const MoveAnswer._('BERHENTI');
const MoveAnswer _$unknownDefaultOpenApi =
    const MoveAnswer._('unknownDefaultOpenApi');

MoveAnswer _$valueOf(String name) {
  switch (name) {
    case 'MANGKAL_DI_SINI':
      return _$MANGKAL_DI_SINI;
    case 'KELILING':
      return _$KELILING;
    case 'BERHENTI':
      return _$BERHENTI;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<MoveAnswer> _$values = BuiltSet<MoveAnswer>(const <MoveAnswer>[
  _$MANGKAL_DI_SINI,
  _$KELILING,
  _$BERHENTI,
  _$unknownDefaultOpenApi,
]);

class _$MoveAnswerMeta {
  const _$MoveAnswerMeta();
  MoveAnswer get MANGKAL_DI_SINI => _$MANGKAL_DI_SINI;
  MoveAnswer get KELILING => _$KELILING;
  MoveAnswer get BERHENTI => _$BERHENTI;
  MoveAnswer get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  MoveAnswer valueOf(String name) => _$valueOf(name);
  BuiltSet<MoveAnswer> get values => _$values;
}

abstract class _$MoveAnswerMixin {
  // ignore: non_constant_identifier_names
  _$MoveAnswerMeta get MoveAnswer => const _$MoveAnswerMeta();
}

Serializer<MoveAnswer> _$moveAnswerSerializer = _$MoveAnswerSerializer();

class _$MoveAnswerSerializer implements PrimitiveSerializer<MoveAnswer> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'MANGKAL_DI_SINI': 'MANGKAL_DI_SINI',
    'KELILING': 'KELILING',
    'BERHENTI': 'BERHENTI',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'MANGKAL_DI_SINI': 'MANGKAL_DI_SINI',
    'KELILING': 'KELILING',
    'BERHENTI': 'BERHENTI',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[MoveAnswer];
  @override
  final String wireName = 'MoveAnswer';

  @override
  Object serialize(Serializers serializers, MoveAnswer object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  MoveAnswer deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      MoveAnswer.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

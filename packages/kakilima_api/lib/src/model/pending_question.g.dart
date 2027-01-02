// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_question.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PendingQuestion _$PINDAH_TEMPAT =
    const PendingQuestion._('PINDAH_TEMPAT');
const PendingQuestion _$unknownDefaultOpenApi =
    const PendingQuestion._('unknownDefaultOpenApi');

PendingQuestion _$valueOf(String name) {
  switch (name) {
    case 'PINDAH_TEMPAT':
      return _$PINDAH_TEMPAT;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<PendingQuestion> _$values =
    BuiltSet<PendingQuestion>(const <PendingQuestion>[
  _$PINDAH_TEMPAT,
  _$unknownDefaultOpenApi,
]);

class _$PendingQuestionMeta {
  const _$PendingQuestionMeta();
  PendingQuestion get PINDAH_TEMPAT => _$PINDAH_TEMPAT;
  PendingQuestion get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  PendingQuestion valueOf(String name) => _$valueOf(name);
  BuiltSet<PendingQuestion> get values => _$values;
}

abstract class _$PendingQuestionMixin {
  // ignore: non_constant_identifier_names
  _$PendingQuestionMeta get PendingQuestion => const _$PendingQuestionMeta();
}

Serializer<PendingQuestion> _$pendingQuestionSerializer =
    _$PendingQuestionSerializer();

class _$PendingQuestionSerializer
    implements PrimitiveSerializer<PendingQuestion> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PINDAH_TEMPAT': 'PINDAH_TEMPAT',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PINDAH_TEMPAT': 'PINDAH_TEMPAT',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[PendingQuestion];
  @override
  final String wireName = 'PendingQuestion';

  @override
  Object serialize(Serializers serializers, PendingQuestion object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  PendingQuestion deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      PendingQuestion.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'pending_question.g.dart';

/// Pertanyaan yang menunggu jawaban pedagang (\"Anda pindah tempat?\").
class PendingQuestion extends EnumClass {
  @BuiltValueEnumConst(wireName: r'PINDAH_TEMPAT')
  static const PendingQuestion PINDAH_TEMPAT = _$PINDAH_TEMPAT;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const PendingQuestion unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<PendingQuestion> get serializer =>
      _$pendingQuestionSerializer;

  const PendingQuestion._(String name) : super(name);

  static BuiltSet<PendingQuestion> get values => _$values;
  static PendingQuestion valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class PendingQuestionMixin = Object with _$PendingQuestionMixin;

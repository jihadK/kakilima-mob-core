//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'move_answer.g.dart';

class MoveAnswer extends EnumClass {
  @BuiltValueEnumConst(wireName: r'MANGKAL_DI_SINI')
  static const MoveAnswer MANGKAL_DI_SINI = _$MANGKAL_DI_SINI;
  @BuiltValueEnumConst(wireName: r'KELILING')
  static const MoveAnswer KELILING = _$KELILING;
  @BuiltValueEnumConst(wireName: r'BERHENTI')
  static const MoveAnswer BERHENTI = _$BERHENTI;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const MoveAnswer unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<MoveAnswer> get serializer => _$moveAnswerSerializer;

  const MoveAnswer._(String name) : super(name);

  static BuiltSet<MoveAnswer> get values => _$values;
  static MoveAnswer valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class MoveAnswerMixin = Object with _$MoveAnswerMixin;

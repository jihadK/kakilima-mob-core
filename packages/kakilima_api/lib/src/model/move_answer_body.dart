//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/move_answer.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'move_answer_body.g.dart';

/// MoveAnswerBody
///
/// Properties:
/// * [answer]
/// * [lat] - Wajib untuk `MANGKAL_DI_SINI` dan `KELILING`; opsional untuk `BERHENTI`.
/// * [lng]
/// * [accuracyM]
@BuiltValue()
abstract class MoveAnswerBody
    implements Built<MoveAnswerBody, MoveAnswerBodyBuilder> {
  @BuiltValueField(wireName: r'answer')
  MoveAnswer get answer;
  // enum answerEnum {  MANGKAL_DI_SINI,  KELILING,  BERHENTI,  };

  /// Wajib untuk `MANGKAL_DI_SINI` dan `KELILING`; opsional untuk `BERHENTI`.
  @BuiltValueField(wireName: r'lat')
  num? get lat;

  @BuiltValueField(wireName: r'lng')
  num? get lng;

  @BuiltValueField(wireName: r'accuracy_m')
  int? get accuracyM;

  MoveAnswerBody._();

  factory MoveAnswerBody([void updates(MoveAnswerBodyBuilder b)]) =
      _$MoveAnswerBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MoveAnswerBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MoveAnswerBody> get serializer =>
      _$MoveAnswerBodySerializer();
}

class _$MoveAnswerBodySerializer
    implements PrimitiveSerializer<MoveAnswerBody> {
  @override
  final Iterable<Type> types = const [MoveAnswerBody, _$MoveAnswerBody];

  @override
  final String wireName = r'MoveAnswerBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MoveAnswerBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'answer';
    yield serializers.serialize(
      object.answer,
      specifiedType: const FullType(MoveAnswer),
    );
    if (object.lat != null) {
      yield r'lat';
      yield serializers.serialize(
        object.lat,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.lng != null) {
      yield r'lng';
      yield serializers.serialize(
        object.lng,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.accuracyM != null) {
      yield r'accuracy_m';
      yield serializers.serialize(
        object.accuracyM,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MoveAnswerBody object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object,
            specifiedType: specifiedType)
        .toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MoveAnswerBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'answer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(MoveAnswer),
          ) as MoveAnswer;
          result.answer = valueDes;
          break;
        case r'lat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.lat = valueDes;
          break;
        case r'lng':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.lng = valueDes;
          break;
        case r'accuracy_m':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.accuracyM = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MoveAnswerBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MoveAnswerBodyBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

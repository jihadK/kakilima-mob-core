//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/move_answer_result.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'move_answer_response.g.dart';

/// MoveAnswerResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class MoveAnswerResponse
    implements Built<MoveAnswerResponse, MoveAnswerResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  MoveAnswerResult get data;

  MoveAnswerResponse._();

  factory MoveAnswerResponse([void updates(MoveAnswerResponseBuilder b)]) =
      _$MoveAnswerResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MoveAnswerResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MoveAnswerResponse> get serializer =>
      _$MoveAnswerResponseSerializer();
}

class _$MoveAnswerResponseSerializer
    implements PrimitiveSerializer<MoveAnswerResponse> {
  @override
  final Iterable<Type> types = const [MoveAnswerResponse, _$MoveAnswerResponse];

  @override
  final String wireName = r'MoveAnswerResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MoveAnswerResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(MoveAnswerResult),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MoveAnswerResponse object, {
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
    required MoveAnswerResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(MoveAnswerResult),
          ) as MoveAnswerResult;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MoveAnswerResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MoveAnswerResponseBuilder();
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

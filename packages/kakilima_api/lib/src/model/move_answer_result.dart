//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/selling_session.dart';
import 'package:kakilima_api/src/model/spot_auto_removed.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'move_answer_result.g.dart';

/// MoveAnswerResult
///
/// Properties:
/// * [session] - `null` setelah `BERHENTI` atau bila sudah OFFLINE.
/// * [spotCreated]
/// * [spotAutoRemoved]
@BuiltValue()
abstract class MoveAnswerResult
    implements Built<MoveAnswerResult, MoveAnswerResultBuilder> {
  /// `null` setelah `BERHENTI` atau bila sudah OFFLINE.
  @BuiltValueField(wireName: r'session')
  SellingSession? get session;

  @BuiltValueField(wireName: r'spot_created')
  bool get spotCreated;

  @BuiltValueField(wireName: r'spot_auto_removed')
  SpotAutoRemoved? get spotAutoRemoved;

  MoveAnswerResult._();

  factory MoveAnswerResult([void updates(MoveAnswerResultBuilder b)]) =
      _$MoveAnswerResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MoveAnswerResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MoveAnswerResult> get serializer =>
      _$MoveAnswerResultSerializer();
}

class _$MoveAnswerResultSerializer
    implements PrimitiveSerializer<MoveAnswerResult> {
  @override
  final Iterable<Type> types = const [MoveAnswerResult, _$MoveAnswerResult];

  @override
  final String wireName = r'MoveAnswerResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MoveAnswerResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'session';
    yield object.session == null
        ? null
        : serializers.serialize(
            object.session,
            specifiedType: const FullType.nullable(SellingSession),
          );
    yield r'spot_created';
    yield serializers.serialize(
      object.spotCreated,
      specifiedType: const FullType(bool),
    );
    yield r'spot_auto_removed';
    yield object.spotAutoRemoved == null
        ? null
        : serializers.serialize(
            object.spotAutoRemoved,
            specifiedType: const FullType.nullable(SpotAutoRemoved),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    MoveAnswerResult object, {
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
    required MoveAnswerResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'session':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SellingSession),
          ) as SellingSession?;
          if (valueDes == null) continue;
          result.session.replace(valueDes);
          break;
        case r'spot_created':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.spotCreated = valueDes;
          break;
        case r'spot_auto_removed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SpotAutoRemoved),
          ) as SpotAutoRemoved?;
          if (valueDes == null) continue;
          result.spotAutoRemoved.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MoveAnswerResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MoveAnswerResultBuilder();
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

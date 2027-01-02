//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/pending_question.dart';
import 'package:kakilima_api/src/model/hidden_reason.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_location_result.g.dart';

/// SessionLocationResult
///
/// Properties:
/// * [accepted] - `false` bila diabaikan (terlalu sering, lebih lama dari titik tersimpan, GPS melompat) — bukan error.
/// * [visibleToBuyers]
/// * [hiddenReason]
/// * [pendingQuestion]
/// * [autoEndAt]
@BuiltValue()
abstract class SessionLocationResult
    implements Built<SessionLocationResult, SessionLocationResultBuilder> {
  /// `false` bila diabaikan (terlalu sering, lebih lama dari titik tersimpan, GPS melompat) — bukan error.
  @BuiltValueField(wireName: r'accepted')
  bool get accepted;

  @BuiltValueField(wireName: r'visible_to_buyers')
  bool get visibleToBuyers;

  @BuiltValueField(wireName: r'hidden_reason')
  HiddenReason? get hiddenReason;
  // enum hiddenReasonEnum {  LOKASI_LAMA,  BELUM_JAWAB_PINDAH,  };

  @BuiltValueField(wireName: r'pending_question')
  PendingQuestion? get pendingQuestion;
  // enum pendingQuestionEnum {  PINDAH_TEMPAT,  };

  @BuiltValueField(wireName: r'auto_end_at')
  DateTime get autoEndAt;

  SessionLocationResult._();

  factory SessionLocationResult(
      [void updates(SessionLocationResultBuilder b)]) = _$SessionLocationResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionLocationResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionLocationResult> get serializer =>
      _$SessionLocationResultSerializer();
}

class _$SessionLocationResultSerializer
    implements PrimitiveSerializer<SessionLocationResult> {
  @override
  final Iterable<Type> types = const [
    SessionLocationResult,
    _$SessionLocationResult
  ];

  @override
  final String wireName = r'SessionLocationResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionLocationResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'accepted';
    yield serializers.serialize(
      object.accepted,
      specifiedType: const FullType(bool),
    );
    yield r'visible_to_buyers';
    yield serializers.serialize(
      object.visibleToBuyers,
      specifiedType: const FullType(bool),
    );
    yield r'hidden_reason';
    yield object.hiddenReason == null
        ? null
        : serializers.serialize(
            object.hiddenReason,
            specifiedType: const FullType.nullable(HiddenReason),
          );
    yield r'pending_question';
    yield object.pendingQuestion == null
        ? null
        : serializers.serialize(
            object.pendingQuestion,
            specifiedType: const FullType.nullable(PendingQuestion),
          );
    yield r'auto_end_at';
    yield serializers.serialize(
      object.autoEndAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionLocationResult object, {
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
    required SessionLocationResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'accepted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.accepted = valueDes;
          break;
        case r'visible_to_buyers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.visibleToBuyers = valueDes;
          break;
        case r'hidden_reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(HiddenReason),
          ) as HiddenReason?;
          if (valueDes == null) continue;
          result.hiddenReason = valueDes;
          break;
        case r'pending_question':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(PendingQuestion),
          ) as PendingQuestion?;
          if (valueDes == null) continue;
          result.pendingQuestion = valueDes;
          break;
        case r'auto_end_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.autoEndAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionLocationResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionLocationResultBuilder();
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

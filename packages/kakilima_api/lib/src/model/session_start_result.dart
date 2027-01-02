//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/spot_suggestion.dart';
import 'package:kakilima_api/src/model/selling_session.dart';
import 'package:kakilima_api/src/model/needs_confirmation.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_start_result.g.dart';

/// SessionStartResult
///
/// Properties:
/// * [session]
/// * [needsConfirmation] - `JUALAN_DI_SINI` atau `null`.
/// * [suggestion]
/// * [alreadyRunning]
@BuiltValue()
abstract class SessionStartResult
    implements Built<SessionStartResult, SessionStartResultBuilder> {
  @BuiltValueField(wireName: r'session')
  SellingSession get session;

  /// `JUALAN_DI_SINI` atau `null`.
  @BuiltValueField(wireName: r'needs_confirmation')
  NeedsConfirmation? get needsConfirmation;
  // enum needsConfirmationEnum {  JUALAN_DI_SINI,  MANGKAL_DI_SINI,  };

  @BuiltValueField(wireName: r'suggestion')
  SpotSuggestion? get suggestion;

  @BuiltValueField(wireName: r'already_running')
  bool get alreadyRunning;

  SessionStartResult._();

  factory SessionStartResult([void updates(SessionStartResultBuilder b)]) =
      _$SessionStartResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionStartResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionStartResult> get serializer =>
      _$SessionStartResultSerializer();
}

class _$SessionStartResultSerializer
    implements PrimitiveSerializer<SessionStartResult> {
  @override
  final Iterable<Type> types = const [SessionStartResult, _$SessionStartResult];

  @override
  final String wireName = r'SessionStartResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionStartResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'session';
    yield serializers.serialize(
      object.session,
      specifiedType: const FullType(SellingSession),
    );
    yield r'needs_confirmation';
    yield object.needsConfirmation == null
        ? null
        : serializers.serialize(
            object.needsConfirmation,
            specifiedType: const FullType.nullable(NeedsConfirmation),
          );
    yield r'suggestion';
    yield object.suggestion == null
        ? null
        : serializers.serialize(
            object.suggestion,
            specifiedType: const FullType.nullable(SpotSuggestion),
          );
    yield r'already_running';
    yield serializers.serialize(
      object.alreadyRunning,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionStartResult object, {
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
    required SessionStartResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'session':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellingSession),
          ) as SellingSession;
          result.session.replace(valueDes);
          break;
        case r'needs_confirmation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(NeedsConfirmation),
          ) as NeedsConfirmation?;
          if (valueDes == null) continue;
          result.needsConfirmation = valueDes;
          break;
        case r'suggestion':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SpotSuggestion),
          ) as SpotSuggestion?;
          if (valueDes == null) continue;
          result.suggestion.replace(valueDes);
          break;
        case r'already_running':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.alreadyRunning = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionStartResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionStartResultBuilder();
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

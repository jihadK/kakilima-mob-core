//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/spot_suggestion.dart';
import 'package:kakilima_api/src/model/selling_session.dart';
import 'package:kakilima_api/src/model/needs_confirmation.dart';
import 'package:kakilima_api/src/model/spot_auto_removed.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_mode_result.g.dart';

/// SessionModeResult
///
/// Properties:
/// * [session]
/// * [needsConfirmation] - `MANGKAL_DI_SINI` (mode belum berubah) atau `null`.
/// * [suggestion]
/// * [spotCreated]
/// * [spotReused] - `new_spot` dikirim tetapi tempat tersimpan dalam radius dipakai (AT2-11): \"Memakai tempat: {nama}\".
/// * [spotAutoRemoved]
@BuiltValue()
abstract class SessionModeResult
    implements Built<SessionModeResult, SessionModeResultBuilder> {
  @BuiltValueField(wireName: r'session')
  SellingSession get session;

  /// `MANGKAL_DI_SINI` (mode belum berubah) atau `null`.
  @BuiltValueField(wireName: r'needs_confirmation')
  NeedsConfirmation? get needsConfirmation;
  // enum needsConfirmationEnum {  JUALAN_DI_SINI,  MANGKAL_DI_SINI,  };

  @BuiltValueField(wireName: r'suggestion')
  SpotSuggestion? get suggestion;

  @BuiltValueField(wireName: r'spot_created')
  bool get spotCreated;

  /// `new_spot` dikirim tetapi tempat tersimpan dalam radius dipakai (AT2-11): \"Memakai tempat: {nama}\".
  @BuiltValueField(wireName: r'spot_reused')
  bool get spotReused;

  @BuiltValueField(wireName: r'spot_auto_removed')
  SpotAutoRemoved? get spotAutoRemoved;

  SessionModeResult._();

  factory SessionModeResult([void updates(SessionModeResultBuilder b)]) =
      _$SessionModeResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionModeResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionModeResult> get serializer =>
      _$SessionModeResultSerializer();
}

class _$SessionModeResultSerializer
    implements PrimitiveSerializer<SessionModeResult> {
  @override
  final Iterable<Type> types = const [SessionModeResult, _$SessionModeResult];

  @override
  final String wireName = r'SessionModeResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionModeResult object, {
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
    yield r'spot_created';
    yield serializers.serialize(
      object.spotCreated,
      specifiedType: const FullType(bool),
    );
    yield r'spot_reused';
    yield serializers.serialize(
      object.spotReused,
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
    SessionModeResult object, {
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
    required SessionModeResultBuilder result,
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
        case r'spot_created':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.spotCreated = valueDes;
          break;
        case r'spot_reused':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.spotReused = valueDes;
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
  SessionModeResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionModeResultBuilder();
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

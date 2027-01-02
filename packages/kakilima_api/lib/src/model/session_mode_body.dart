//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/selling_mode.dart';
import 'package:kakilima_api/src/model/new_spot_input.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_mode_body.g.dart';

/// SessionModeBody
///
/// Properties:
/// * [mode]
/// * [lat]
/// * [lng]
/// * [accuracyM]
/// * [spotId] - Hanya `MANGKAL`; tidak boleh bersama `new_spot`.
/// * [newSpot] - Hanya `MANGKAL` — \"Ya, mangkal di sini\" dari lembar H16/H17.
@BuiltValue()
abstract class SessionModeBody
    implements Built<SessionModeBody, SessionModeBodyBuilder> {
  @BuiltValueField(wireName: r'mode')
  SellingMode get mode;
  // enum modeEnum {  KELILING,  MANGKAL,  };

  @BuiltValueField(wireName: r'lat')
  num get lat;

  @BuiltValueField(wireName: r'lng')
  num get lng;

  @BuiltValueField(wireName: r'accuracy_m')
  int? get accuracyM;

  /// Hanya `MANGKAL`; tidak boleh bersama `new_spot`.
  @BuiltValueField(wireName: r'spot_id')
  int? get spotId;

  /// Hanya `MANGKAL` — \"Ya, mangkal di sini\" dari lembar H16/H17.
  @BuiltValueField(wireName: r'new_spot')
  NewSpotInput? get newSpot;

  SessionModeBody._();

  factory SessionModeBody([void updates(SessionModeBodyBuilder b)]) =
      _$SessionModeBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionModeBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionModeBody> get serializer =>
      _$SessionModeBodySerializer();
}

class _$SessionModeBodySerializer
    implements PrimitiveSerializer<SessionModeBody> {
  @override
  final Iterable<Type> types = const [SessionModeBody, _$SessionModeBody];

  @override
  final String wireName = r'SessionModeBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionModeBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'mode';
    yield serializers.serialize(
      object.mode,
      specifiedType: const FullType(SellingMode),
    );
    yield r'lat';
    yield serializers.serialize(
      object.lat,
      specifiedType: const FullType(num),
    );
    yield r'lng';
    yield serializers.serialize(
      object.lng,
      specifiedType: const FullType(num),
    );
    if (object.accuracyM != null) {
      yield r'accuracy_m';
      yield serializers.serialize(
        object.accuracyM,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.spotId != null) {
      yield r'spot_id';
      yield serializers.serialize(
        object.spotId,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.newSpot != null) {
      yield r'new_spot';
      yield serializers.serialize(
        object.newSpot,
        specifiedType: const FullType.nullable(NewSpotInput),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionModeBody object, {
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
    required SessionModeBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellingMode),
          ) as SellingMode;
          result.mode = valueDes;
          break;
        case r'lat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.lat = valueDes;
          break;
        case r'lng':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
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
        case r'spot_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.spotId = valueDes;
          break;
        case r'new_spot':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(NewSpotInput),
          ) as NewSpotInput?;
          if (valueDes == null) continue;
          result.newSpot.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionModeBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionModeBodyBuilder();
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

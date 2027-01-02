//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/location_trigger.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_location_body.g.dart';

/// SessionLocationBody
///
/// Properties:
/// * [lat]
/// * [lng]
/// * [accuracyM]
/// * [recordedAt] - Waktu posisi diambil HP (offset apa pun). Kosong = waktu server. > 2 menit di depan → 422.
/// * [trigger]
@BuiltValue()
abstract class SessionLocationBody
    implements Built<SessionLocationBody, SessionLocationBodyBuilder> {
  @BuiltValueField(wireName: r'lat')
  num get lat;

  @BuiltValueField(wireName: r'lng')
  num get lng;

  @BuiltValueField(wireName: r'accuracy_m')
  int? get accuracyM;

  /// Waktu posisi diambil HP (offset apa pun). Kosong = waktu server. > 2 menit di depan → 422.
  @BuiltValueField(wireName: r'recorded_at')
  DateTime? get recordedAt;

  @BuiltValueField(wireName: r'trigger')
  LocationTrigger get trigger;
  // enum triggerEnum {  GPS_BERKALA,  MANUAL,  GEOFENCE_KELUAR,  GEOFENCE_MASUK,  APP_DIBUKA,  };

  SessionLocationBody._();

  factory SessionLocationBody([void updates(SessionLocationBodyBuilder b)]) =
      _$SessionLocationBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionLocationBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionLocationBody> get serializer =>
      _$SessionLocationBodySerializer();
}

class _$SessionLocationBodySerializer
    implements PrimitiveSerializer<SessionLocationBody> {
  @override
  final Iterable<Type> types = const [
    SessionLocationBody,
    _$SessionLocationBody
  ];

  @override
  final String wireName = r'SessionLocationBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionLocationBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.recordedAt != null) {
      yield r'recorded_at';
      yield serializers.serialize(
        object.recordedAt,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    yield r'trigger';
    yield serializers.serialize(
      object.trigger,
      specifiedType: const FullType(LocationTrigger),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionLocationBody object, {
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
    required SessionLocationBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'recorded_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.recordedAt = valueDes;
          break;
        case r'trigger':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LocationTrigger),
          ) as LocationTrigger;
          result.trigger = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionLocationBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionLocationBodyBuilder();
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

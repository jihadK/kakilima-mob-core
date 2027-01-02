//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'own_spot_schedule.g.dart';

/// Baris jadwal (jam setempat lapak); baris dengan jam sama digabung per hari.
///
/// Properties:
/// * [days] - Hari mulai, 1 = Senin … 7 = Minggu.
/// * [daysLabel]
/// * [start]
/// * [end]
/// * [crossesMidnight] - `end` ≤ `start` — selesai keesokan hari (label \"selesai besok pagi\").
@BuiltValue()
abstract class OwnSpotSchedule
    implements Built<OwnSpotSchedule, OwnSpotScheduleBuilder> {
  /// Hari mulai, 1 = Senin … 7 = Minggu.
  @BuiltValueField(wireName: r'days')
  BuiltList<int> get days;

  @BuiltValueField(wireName: r'days_label')
  String get daysLabel;

  @BuiltValueField(wireName: r'start')
  String get start;

  @BuiltValueField(wireName: r'end')
  String get end;

  /// `end` ≤ `start` — selesai keesokan hari (label \"selesai besok pagi\").
  @BuiltValueField(wireName: r'crosses_midnight')
  bool get crossesMidnight;

  OwnSpotSchedule._();

  factory OwnSpotSchedule([void updates(OwnSpotScheduleBuilder b)]) =
      _$OwnSpotSchedule;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OwnSpotScheduleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OwnSpotSchedule> get serializer =>
      _$OwnSpotScheduleSerializer();
}

class _$OwnSpotScheduleSerializer
    implements PrimitiveSerializer<OwnSpotSchedule> {
  @override
  final Iterable<Type> types = const [OwnSpotSchedule, _$OwnSpotSchedule];

  @override
  final String wireName = r'OwnSpotSchedule';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OwnSpotSchedule object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'days';
    yield serializers.serialize(
      object.days,
      specifiedType: const FullType(BuiltList, [FullType(int)]),
    );
    yield r'days_label';
    yield serializers.serialize(
      object.daysLabel,
      specifiedType: const FullType(String),
    );
    yield r'start';
    yield serializers.serialize(
      object.start,
      specifiedType: const FullType(String),
    );
    yield r'end';
    yield serializers.serialize(
      object.end,
      specifiedType: const FullType(String),
    );
    yield r'crosses_midnight';
    yield serializers.serialize(
      object.crossesMidnight,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OwnSpotSchedule object, {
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
    required OwnSpotScheduleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'days':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(int)]),
          ) as BuiltList<int>;
          result.days.replace(valueDes);
          break;
        case r'days_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.daysLabel = valueDes;
          break;
        case r'start':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.start = valueDes;
          break;
        case r'end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.end = valueDes;
          break;
        case r'crosses_midnight':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.crossesMidnight = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OwnSpotSchedule deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OwnSpotScheduleBuilder();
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

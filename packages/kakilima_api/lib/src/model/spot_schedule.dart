//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'spot_schedule.g.dart';

/// Jadwal di tempat itu, jam setempat lapak (`timezone`).
///
/// Properties:
/// * [days] - 1 = Senin … 7 = Minggu.
/// * [daysLabel]
/// * [start]
/// * [end]
/// * [hoursLabel] - Sejak 0.5.2. Jam siap tampil, gaya Indonesia.
/// * [crossesMidnight] - Sejak 0.5.2. `end` ≤ `start` — selesai keesokan hari (KPT-142).
@BuiltValue()
abstract class SpotSchedule
    implements Built<SpotSchedule, SpotScheduleBuilder> {
  /// 1 = Senin … 7 = Minggu.
  @BuiltValueField(wireName: r'days')
  BuiltList<int> get days;

  @BuiltValueField(wireName: r'days_label')
  String get daysLabel;

  @BuiltValueField(wireName: r'start')
  String get start;

  @BuiltValueField(wireName: r'end')
  String get end;

  /// Sejak 0.5.2. Jam siap tampil, gaya Indonesia.
  @BuiltValueField(wireName: r'hours_label')
  String get hoursLabel;

  /// Sejak 0.5.2. `end` ≤ `start` — selesai keesokan hari (KPT-142).
  @BuiltValueField(wireName: r'crosses_midnight')
  bool get crossesMidnight;

  SpotSchedule._();

  factory SpotSchedule([void updates(SpotScheduleBuilder b)]) = _$SpotSchedule;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SpotScheduleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SpotSchedule> get serializer => _$SpotScheduleSerializer();
}

class _$SpotScheduleSerializer implements PrimitiveSerializer<SpotSchedule> {
  @override
  final Iterable<Type> types = const [SpotSchedule, _$SpotSchedule];

  @override
  final String wireName = r'SpotSchedule';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SpotSchedule object, {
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
    yield r'hours_label';
    yield serializers.serialize(
      object.hoursLabel,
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
    SpotSchedule object, {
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
    required SpotScheduleBuilder result,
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
        case r'hours_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.hoursLabel = valueDes;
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
  SpotSchedule deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SpotScheduleBuilder();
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

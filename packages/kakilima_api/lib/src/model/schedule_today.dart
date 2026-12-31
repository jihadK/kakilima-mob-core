//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'schedule_today.g.dart';

/// ScheduleToday
///
/// Properties:
/// * [label]
/// * [isNow] - Jam sekarang (jam lapak) di dalam jadwal itu.
@BuiltValue()
abstract class ScheduleToday
    implements Built<ScheduleToday, ScheduleTodayBuilder> {
  @BuiltValueField(wireName: r'label')
  String get label;

  /// Jam sekarang (jam lapak) di dalam jadwal itu.
  @BuiltValueField(wireName: r'is_now')
  bool get isNow;

  ScheduleToday._();

  factory ScheduleToday([void updates(ScheduleTodayBuilder b)]) =
      _$ScheduleToday;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ScheduleTodayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ScheduleToday> get serializer =>
      _$ScheduleTodaySerializer();
}

class _$ScheduleTodaySerializer implements PrimitiveSerializer<ScheduleToday> {
  @override
  final Iterable<Type> types = const [ScheduleToday, _$ScheduleToday];

  @override
  final String wireName = r'ScheduleToday';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ScheduleToday object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
    );
    yield r'is_now';
    yield serializers.serialize(
      object.isNow,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ScheduleToday object, {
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
    required ScheduleTodayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
          break;
        case r'is_now':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isNow = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ScheduleToday deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ScheduleTodayBuilder();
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

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'day_time_value.g.dart';

/// \"H-n jam\" di zona lapak, mis. H-1 20:00.
///
/// Properties:
/// * [daysBefore]
/// * [time]
@BuiltValue()
abstract class DayTimeValue
    implements Built<DayTimeValue, DayTimeValueBuilder> {
  @BuiltValueField(wireName: r'days_before')
  int get daysBefore;

  @BuiltValueField(wireName: r'time')
  String get time;

  DayTimeValue._();

  factory DayTimeValue([void updates(DayTimeValueBuilder b)]) = _$DayTimeValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DayTimeValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DayTimeValue> get serializer => _$DayTimeValueSerializer();
}

class _$DayTimeValueSerializer implements PrimitiveSerializer<DayTimeValue> {
  @override
  final Iterable<Type> types = const [DayTimeValue, _$DayTimeValue];

  @override
  final String wireName = r'DayTimeValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DayTimeValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'days_before';
    yield serializers.serialize(
      object.daysBefore,
      specifiedType: const FullType(int),
    );
    yield r'time';
    yield serializers.serialize(
      object.time,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DayTimeValue object, {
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
    required DayTimeValueBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'days_before':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.daysBefore = valueDes;
          break;
        case r'time':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.time = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DayTimeValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DayTimeValueBuilder();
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

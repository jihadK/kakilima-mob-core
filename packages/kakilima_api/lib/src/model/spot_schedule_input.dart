//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'spot_schedule_input.g.dart';

/// SpotScheduleInput
///
/// Properties:
/// * [days]
/// * [start]
/// * [end]
@BuiltValue()
abstract class SpotScheduleInput
    implements Built<SpotScheduleInput, SpotScheduleInputBuilder> {
  @BuiltValueField(wireName: r'days')
  BuiltList<int> get days;

  @BuiltValueField(wireName: r'start')
  String get start;

  @BuiltValueField(wireName: r'end')
  String get end;

  SpotScheduleInput._();

  factory SpotScheduleInput([void updates(SpotScheduleInputBuilder b)]) =
      _$SpotScheduleInput;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SpotScheduleInputBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SpotScheduleInput> get serializer =>
      _$SpotScheduleInputSerializer();
}

class _$SpotScheduleInputSerializer
    implements PrimitiveSerializer<SpotScheduleInput> {
  @override
  final Iterable<Type> types = const [SpotScheduleInput, _$SpotScheduleInput];

  @override
  final String wireName = r'SpotScheduleInput';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SpotScheduleInput object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'days';
    yield serializers.serialize(
      object.days,
      specifiedType: const FullType(BuiltList, [FullType(int)]),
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
  }

  @override
  Object serialize(
    Serializers serializers,
    SpotScheduleInput object, {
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
    required SpotScheduleInputBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SpotScheduleInput deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SpotScheduleInputBuilder();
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

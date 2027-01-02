//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'schedule_warning.g.dart';

/// Jadwal tempat **lain** yang jamnya bertumpuk dengan jadwal yang baru disimpan (AT2-13: peringatan, bukan penolakan). `day` = hari mulainya jam yang bertumpuk; `start`/`end` = jadwal tempat lain itu.
///
/// Properties:
/// * [day]
/// * [dayLabel]
/// * [otherSpotId]
/// * [otherSpotName]
/// * [start]
/// * [end]
/// * [message]
@BuiltValue()
abstract class ScheduleWarning
    implements Built<ScheduleWarning, ScheduleWarningBuilder> {
  @BuiltValueField(wireName: r'day')
  int get day;

  @BuiltValueField(wireName: r'day_label')
  String get dayLabel;

  @BuiltValueField(wireName: r'other_spot_id')
  int get otherSpotId;

  @BuiltValueField(wireName: r'other_spot_name')
  String get otherSpotName;

  @BuiltValueField(wireName: r'start')
  String get start;

  @BuiltValueField(wireName: r'end')
  String get end;

  @BuiltValueField(wireName: r'message')
  String get message;

  ScheduleWarning._();

  factory ScheduleWarning([void updates(ScheduleWarningBuilder b)]) =
      _$ScheduleWarning;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ScheduleWarningBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ScheduleWarning> get serializer =>
      _$ScheduleWarningSerializer();
}

class _$ScheduleWarningSerializer
    implements PrimitiveSerializer<ScheduleWarning> {
  @override
  final Iterable<Type> types = const [ScheduleWarning, _$ScheduleWarning];

  @override
  final String wireName = r'ScheduleWarning';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ScheduleWarning object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'day';
    yield serializers.serialize(
      object.day,
      specifiedType: const FullType(int),
    );
    yield r'day_label';
    yield serializers.serialize(
      object.dayLabel,
      specifiedType: const FullType(String),
    );
    yield r'other_spot_id';
    yield serializers.serialize(
      object.otherSpotId,
      specifiedType: const FullType(int),
    );
    yield r'other_spot_name';
    yield serializers.serialize(
      object.otherSpotName,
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
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ScheduleWarning object, {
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
    required ScheduleWarningBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'day':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.day = valueDes;
          break;
        case r'day_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.dayLabel = valueDes;
          break;
        case r'other_spot_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.otherSpotId = valueDes;
          break;
        case r'other_spot_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.otherSpotName = valueDes;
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
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ScheduleWarning deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ScheduleWarningBuilder();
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

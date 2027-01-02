//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/own_spot.dart';
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/schedule_warning.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'spot_schedules_result.g.dart';

/// SpotSchedulesResult
///
/// Properties:
/// * [spot]
/// * [warnings]
@BuiltValue()
abstract class SpotSchedulesResult
    implements Built<SpotSchedulesResult, SpotSchedulesResultBuilder> {
  @BuiltValueField(wireName: r'spot')
  OwnSpot get spot;

  @BuiltValueField(wireName: r'warnings')
  BuiltList<ScheduleWarning> get warnings;

  SpotSchedulesResult._();

  factory SpotSchedulesResult([void updates(SpotSchedulesResultBuilder b)]) =
      _$SpotSchedulesResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SpotSchedulesResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SpotSchedulesResult> get serializer =>
      _$SpotSchedulesResultSerializer();
}

class _$SpotSchedulesResultSerializer
    implements PrimitiveSerializer<SpotSchedulesResult> {
  @override
  final Iterable<Type> types = const [
    SpotSchedulesResult,
    _$SpotSchedulesResult
  ];

  @override
  final String wireName = r'SpotSchedulesResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SpotSchedulesResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'spot';
    yield serializers.serialize(
      object.spot,
      specifiedType: const FullType(OwnSpot),
    );
    yield r'warnings';
    yield serializers.serialize(
      object.warnings,
      specifiedType: const FullType(BuiltList, [FullType(ScheduleWarning)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SpotSchedulesResult object, {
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
    required SpotSchedulesResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'spot':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OwnSpot),
          ) as OwnSpot;
          result.spot.replace(valueDes);
          break;
        case r'warnings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType:
                const FullType(BuiltList, [FullType(ScheduleWarning)]),
          ) as BuiltList<ScheduleWarning>;
          result.warnings.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SpotSchedulesResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SpotSchedulesResultBuilder();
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

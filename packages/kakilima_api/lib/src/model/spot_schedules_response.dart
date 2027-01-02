//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/spot_schedules_result.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'spot_schedules_response.g.dart';

/// SpotSchedulesResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class SpotSchedulesResponse
    implements Built<SpotSchedulesResponse, SpotSchedulesResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  SpotSchedulesResult get data;

  SpotSchedulesResponse._();

  factory SpotSchedulesResponse(
      [void updates(SpotSchedulesResponseBuilder b)]) = _$SpotSchedulesResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SpotSchedulesResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SpotSchedulesResponse> get serializer =>
      _$SpotSchedulesResponseSerializer();
}

class _$SpotSchedulesResponseSerializer
    implements PrimitiveSerializer<SpotSchedulesResponse> {
  @override
  final Iterable<Type> types = const [
    SpotSchedulesResponse,
    _$SpotSchedulesResponse
  ];

  @override
  final String wireName = r'SpotSchedulesResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SpotSchedulesResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(SpotSchedulesResult),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SpotSchedulesResponse object, {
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
    required SpotSchedulesResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SpotSchedulesResult),
          ) as SpotSchedulesResult;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SpotSchedulesResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SpotSchedulesResponseBuilder();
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

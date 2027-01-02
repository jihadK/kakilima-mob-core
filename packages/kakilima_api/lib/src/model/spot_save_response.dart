//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/spot_save_result.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'spot_save_response.g.dart';

/// SpotSaveResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class SpotSaveResponse
    implements Built<SpotSaveResponse, SpotSaveResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  SpotSaveResult get data;

  SpotSaveResponse._();

  factory SpotSaveResponse([void updates(SpotSaveResponseBuilder b)]) =
      _$SpotSaveResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SpotSaveResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SpotSaveResponse> get serializer =>
      _$SpotSaveResponseSerializer();
}

class _$SpotSaveResponseSerializer
    implements PrimitiveSerializer<SpotSaveResponse> {
  @override
  final Iterable<Type> types = const [SpotSaveResponse, _$SpotSaveResponse];

  @override
  final String wireName = r'SpotSaveResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SpotSaveResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(SpotSaveResult),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SpotSaveResponse object, {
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
    required SpotSaveResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SpotSaveResult),
          ) as SpotSaveResult;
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
  SpotSaveResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SpotSaveResponseBuilder();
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

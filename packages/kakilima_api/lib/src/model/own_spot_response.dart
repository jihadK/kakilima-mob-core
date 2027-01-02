//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/own_spot.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'own_spot_response.g.dart';

/// OwnSpotResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class OwnSpotResponse
    implements Built<OwnSpotResponse, OwnSpotResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  OwnSpot get data;

  OwnSpotResponse._();

  factory OwnSpotResponse([void updates(OwnSpotResponseBuilder b)]) =
      _$OwnSpotResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OwnSpotResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OwnSpotResponse> get serializer =>
      _$OwnSpotResponseSerializer();
}

class _$OwnSpotResponseSerializer
    implements PrimitiveSerializer<OwnSpotResponse> {
  @override
  final Iterable<Type> types = const [OwnSpotResponse, _$OwnSpotResponse];

  @override
  final String wireName = r'OwnSpotResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OwnSpotResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(OwnSpot),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OwnSpotResponse object, {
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
    required OwnSpotResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OwnSpot),
          ) as OwnSpot;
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
  OwnSpotResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OwnSpotResponseBuilder();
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

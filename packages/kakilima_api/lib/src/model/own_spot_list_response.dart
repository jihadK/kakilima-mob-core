//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/own_spot.dart';
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/own_spot_list_meta.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'own_spot_list_response.g.dart';

/// OwnSpotListResponse
///
/// Properties:
/// * [data]
/// * [meta]
@BuiltValue()
abstract class OwnSpotListResponse
    implements Built<OwnSpotListResponse, OwnSpotListResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<OwnSpot> get data;

  @BuiltValueField(wireName: r'meta')
  OwnSpotListMeta get meta;

  OwnSpotListResponse._();

  factory OwnSpotListResponse([void updates(OwnSpotListResponseBuilder b)]) =
      _$OwnSpotListResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OwnSpotListResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OwnSpotListResponse> get serializer =>
      _$OwnSpotListResponseSerializer();
}

class _$OwnSpotListResponseSerializer
    implements PrimitiveSerializer<OwnSpotListResponse> {
  @override
  final Iterable<Type> types = const [
    OwnSpotListResponse,
    _$OwnSpotListResponse
  ];

  @override
  final String wireName = r'OwnSpotListResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OwnSpotListResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(OwnSpot)]),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(OwnSpotListMeta),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OwnSpotListResponse object, {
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
    required OwnSpotListResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(OwnSpot)]),
          ) as BuiltList<OwnSpot>;
          result.data.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OwnSpotListMeta),
          ) as OwnSpotListMeta;
          result.meta.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OwnSpotListResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OwnSpotListResponseBuilder();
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

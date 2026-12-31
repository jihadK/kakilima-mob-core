//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/seller_nearby_meta.dart';
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/seller_nearby.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_nearby_response.g.dart';

/// SellerNearbyResponse
///
/// Properties:
/// * [data]
/// * [meta]
@BuiltValue()
abstract class SellerNearbyResponse
    implements Built<SellerNearbyResponse, SellerNearbyResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<SellerNearby> get data;

  @BuiltValueField(wireName: r'meta')
  SellerNearbyMeta get meta;

  SellerNearbyResponse._();

  factory SellerNearbyResponse([void updates(SellerNearbyResponseBuilder b)]) =
      _$SellerNearbyResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerNearbyResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerNearbyResponse> get serializer =>
      _$SellerNearbyResponseSerializer();
}

class _$SellerNearbyResponseSerializer
    implements PrimitiveSerializer<SellerNearbyResponse> {
  @override
  final Iterable<Type> types = const [
    SellerNearbyResponse,
    _$SellerNearbyResponse
  ];

  @override
  final String wireName = r'SellerNearbyResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerNearbyResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(SellerNearby)]),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(SellerNearbyMeta),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerNearbyResponse object, {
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
    required SellerNearbyResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(SellerNearby)]),
          ) as BuiltList<SellerNearby>;
          result.data.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellerNearbyMeta),
          ) as SellerNearbyMeta;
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
  SellerNearbyResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerNearbyResponseBuilder();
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

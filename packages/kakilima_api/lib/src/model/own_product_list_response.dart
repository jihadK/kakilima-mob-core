//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/own_product_list_meta.dart';
import 'package:kakilima_api/src/model/own_product.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'own_product_list_response.g.dart';

/// OwnProductListResponse
///
/// Properties:
/// * [data]
/// * [meta]
@BuiltValue()
abstract class OwnProductListResponse
    implements Built<OwnProductListResponse, OwnProductListResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<OwnProduct> get data;

  @BuiltValueField(wireName: r'meta')
  OwnProductListMeta get meta;

  OwnProductListResponse._();

  factory OwnProductListResponse(
          [void updates(OwnProductListResponseBuilder b)]) =
      _$OwnProductListResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OwnProductListResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OwnProductListResponse> get serializer =>
      _$OwnProductListResponseSerializer();
}

class _$OwnProductListResponseSerializer
    implements PrimitiveSerializer<OwnProductListResponse> {
  @override
  final Iterable<Type> types = const [
    OwnProductListResponse,
    _$OwnProductListResponse
  ];

  @override
  final String wireName = r'OwnProductListResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OwnProductListResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(OwnProduct)]),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(OwnProductListMeta),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OwnProductListResponse object, {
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
    required OwnProductListResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(OwnProduct)]),
          ) as BuiltList<OwnProduct>;
          result.data.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OwnProductListMeta),
          ) as OwnProductListMeta;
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
  OwnProductListResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OwnProductListResponseBuilder();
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

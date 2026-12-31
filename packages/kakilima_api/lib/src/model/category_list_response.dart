//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/category.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'category_list_response.g.dart';

/// CategoryListResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class CategoryListResponse
    implements Built<CategoryListResponse, CategoryListResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<Category> get data;

  CategoryListResponse._();

  factory CategoryListResponse([void updates(CategoryListResponseBuilder b)]) =
      _$CategoryListResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CategoryListResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CategoryListResponse> get serializer =>
      _$CategoryListResponseSerializer();
}

class _$CategoryListResponseSerializer
    implements PrimitiveSerializer<CategoryListResponse> {
  @override
  final Iterable<Type> types = const [
    CategoryListResponse,
    _$CategoryListResponse
  ];

  @override
  final String wireName = r'CategoryListResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CategoryListResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(Category)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CategoryListResponse object, {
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
    required CategoryListResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(Category)]),
          ) as BuiltList<Category>;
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
  CategoryListResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CategoryListResponseBuilder();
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

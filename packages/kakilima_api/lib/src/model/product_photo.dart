//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_photo.g.dart';

/// ProductPhoto
///
/// Properties:
/// * [id]
/// * [url] - Salinan publik JPEG sisi terpanjang 640 px (`media/products/…_640.jpg`, AT2-26).
/// * [thumbUrl] - Salinan publik JPEG sisi terpanjang 160 px (daftar H22/W13).
@BuiltValue()
abstract class ProductPhoto
    implements Built<ProductPhoto, ProductPhotoBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  /// Salinan publik JPEG sisi terpanjang 640 px (`media/products/…_640.jpg`, AT2-26).
  @BuiltValueField(wireName: r'url')
  String get url;

  /// Salinan publik JPEG sisi terpanjang 160 px (daftar H22/W13).
  @BuiltValueField(wireName: r'thumb_url')
  String get thumbUrl;

  ProductPhoto._();

  factory ProductPhoto([void updates(ProductPhotoBuilder b)]) = _$ProductPhoto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductPhotoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductPhoto> get serializer => _$ProductPhotoSerializer();
}

class _$ProductPhotoSerializer implements PrimitiveSerializer<ProductPhoto> {
  @override
  final Iterable<Type> types = const [ProductPhoto, _$ProductPhoto];

  @override
  final String wireName = r'ProductPhoto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductPhoto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'url';
    yield serializers.serialize(
      object.url,
      specifiedType: const FullType(String),
    );
    yield r'thumb_url';
    yield serializers.serialize(
      object.thumbUrl,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductPhoto object, {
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
    required ProductPhotoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.url = valueDes;
          break;
        case r'thumb_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.thumbUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductPhoto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductPhotoBuilder();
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

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'browse_category.g.dart';

/// BrowseCategory
///
/// Properties:
/// * [id]
/// * [name]
/// * [iconUrl] - Ikon kategori, atau ikon umum bila kategori belum punya ikon.
@BuiltValue()
abstract class BrowseCategory
    implements Built<BrowseCategory, BrowseCategoryBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  /// Ikon kategori, atau ikon umum bila kategori belum punya ikon.
  @BuiltValueField(wireName: r'icon_url')
  String get iconUrl;

  BrowseCategory._();

  factory BrowseCategory([void updates(BrowseCategoryBuilder b)]) =
      _$BrowseCategory;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BrowseCategoryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BrowseCategory> get serializer =>
      _$BrowseCategorySerializer();
}

class _$BrowseCategorySerializer
    implements PrimitiveSerializer<BrowseCategory> {
  @override
  final Iterable<Type> types = const [BrowseCategory, _$BrowseCategory];

  @override
  final String wireName = r'BrowseCategory';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BrowseCategory object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'icon_url';
    yield serializers.serialize(
      object.iconUrl,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BrowseCategory object, {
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
    required BrowseCategoryBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'icon_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.iconUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BrowseCategory deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BrowseCategoryBuilder();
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

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'products_summary.g.dart';

/// ProductsSummary
///
/// Properties:
/// * [available]
/// * [unavailable]
/// * [hiddenByAdmin]
/// * [withoutPhoto]
/// * [label]
@BuiltValue()
abstract class ProductsSummary
    implements Built<ProductsSummary, ProductsSummaryBuilder> {
  @BuiltValueField(wireName: r'available')
  int get available;

  @BuiltValueField(wireName: r'unavailable')
  int get unavailable;

  @BuiltValueField(wireName: r'hidden_by_admin')
  int get hiddenByAdmin;

  @BuiltValueField(wireName: r'without_photo')
  int get withoutPhoto;

  @BuiltValueField(wireName: r'label')
  String get label;

  ProductsSummary._();

  factory ProductsSummary([void updates(ProductsSummaryBuilder b)]) =
      _$ProductsSummary;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductsSummaryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductsSummary> get serializer =>
      _$ProductsSummarySerializer();
}

class _$ProductsSummarySerializer
    implements PrimitiveSerializer<ProductsSummary> {
  @override
  final Iterable<Type> types = const [ProductsSummary, _$ProductsSummary];

  @override
  final String wireName = r'ProductsSummary';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductsSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'available';
    yield serializers.serialize(
      object.available,
      specifiedType: const FullType(int),
    );
    yield r'unavailable';
    yield serializers.serialize(
      object.unavailable,
      specifiedType: const FullType(int),
    );
    yield r'hidden_by_admin';
    yield serializers.serialize(
      object.hiddenByAdmin,
      specifiedType: const FullType(int),
    );
    yield r'without_photo';
    yield serializers.serialize(
      object.withoutPhoto,
      specifiedType: const FullType(int),
    );
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductsSummary object, {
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
    required ProductsSummaryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.available = valueDes;
          break;
        case r'unavailable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.unavailable = valueDes;
          break;
        case r'hidden_by_admin':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.hiddenByAdmin = valueDes;
          break;
        case r'without_photo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.withoutPhoto = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductsSummary deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductsSummaryBuilder();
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

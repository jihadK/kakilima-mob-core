//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_hidden_by_admin.g.dart';

/// Produk disembunyikan Admin (AT2-08) — pedagang tidak bisa menampilkannya kembali.
///
/// Properties:
/// * [reasonCode] - Kode dari grup `PRODUK_SEMBUNYI`.
/// * [reason]
/// * [note]
/// * [at]
@BuiltValue()
abstract class ProductHiddenByAdmin
    implements Built<ProductHiddenByAdmin, ProductHiddenByAdminBuilder> {
  /// Kode dari grup `PRODUK_SEMBUNYI`.
  @BuiltValueField(wireName: r'reason_code')
  String get reasonCode;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'note')
  String? get note;

  @BuiltValueField(wireName: r'at')
  DateTime get at;

  ProductHiddenByAdmin._();

  factory ProductHiddenByAdmin([void updates(ProductHiddenByAdminBuilder b)]) =
      _$ProductHiddenByAdmin;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductHiddenByAdminBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductHiddenByAdmin> get serializer =>
      _$ProductHiddenByAdminSerializer();
}

class _$ProductHiddenByAdminSerializer
    implements PrimitiveSerializer<ProductHiddenByAdmin> {
  @override
  final Iterable<Type> types = const [
    ProductHiddenByAdmin,
    _$ProductHiddenByAdmin
  ];

  @override
  final String wireName = r'ProductHiddenByAdmin';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductHiddenByAdmin object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'reason_code';
    yield serializers.serialize(
      object.reasonCode,
      specifiedType: const FullType(String),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'note';
    yield object.note == null
        ? null
        : serializers.serialize(
            object.note,
            specifiedType: const FullType.nullable(String),
          );
    yield r'at';
    yield serializers.serialize(
      object.at,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductHiddenByAdmin object, {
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
    required ProductHiddenByAdminBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'reason_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reasonCode = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        case r'at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.at = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductHiddenByAdmin deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductHiddenByAdminBuilder();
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

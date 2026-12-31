//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'completion.g.dart';

/// Tingkat penyelesaian (BR-AMN-06, AT3-14). Di bawah `amn.tampil_penyelesaian_min_pesanan` pesanan diterima → `is_new = true`, \"Pedagang baru\". Sampai PLAN-04 semua lapak \"Pedagang baru\".
///
/// Properties:
/// * [isNew]
/// * [percent]
/// * [orders] - Jumlah pesanan diterima sepanjang waktu.
/// * [label]
@BuiltValue()
abstract class Completion implements Built<Completion, CompletionBuilder> {
  @BuiltValueField(wireName: r'is_new')
  bool get isNew;

  @BuiltValueField(wireName: r'percent')
  int? get percent;

  /// Jumlah pesanan diterima sepanjang waktu.
  @BuiltValueField(wireName: r'orders')
  int? get orders;

  @BuiltValueField(wireName: r'label')
  String get label;

  Completion._();

  factory Completion([void updates(CompletionBuilder b)]) = _$Completion;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CompletionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Completion> get serializer => _$CompletionSerializer();
}

class _$CompletionSerializer implements PrimitiveSerializer<Completion> {
  @override
  final Iterable<Type> types = const [Completion, _$Completion];

  @override
  final String wireName = r'Completion';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Completion object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'is_new';
    yield serializers.serialize(
      object.isNew,
      specifiedType: const FullType(bool),
    );
    yield r'percent';
    yield object.percent == null
        ? null
        : serializers.serialize(
            object.percent,
            specifiedType: const FullType.nullable(int),
          );
    yield r'orders';
    yield object.orders == null
        ? null
        : serializers.serialize(
            object.orders,
            specifiedType: const FullType.nullable(int),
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
    Completion object, {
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
    required CompletionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'is_new':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isNew = valueDes;
          break;
        case r'percent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.percent = valueDes;
          break;
        case r'orders':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.orders = valueDes;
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
  Completion deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CompletionBuilder();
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

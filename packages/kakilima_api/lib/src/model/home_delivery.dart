//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'home_delivery.g.dart';

/// HomeDelivery
///
/// Properties:
/// * [enabled]
/// * [fee]
/// * [radiusKm] - Radius yang berlaku (isian lapak, atau parameter bila kosong).
/// * [radiusIsDefault]
@BuiltValue()
abstract class HomeDelivery
    implements Built<HomeDelivery, HomeDeliveryBuilder> {
  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  @BuiltValueField(wireName: r'fee')
  int get fee;

  /// Radius yang berlaku (isian lapak, atau parameter bila kosong).
  @BuiltValueField(wireName: r'radius_km')
  num get radiusKm;

  @BuiltValueField(wireName: r'radius_is_default')
  bool get radiusIsDefault;

  HomeDelivery._();

  factory HomeDelivery([void updates(HomeDeliveryBuilder b)]) = _$HomeDelivery;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HomeDeliveryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HomeDelivery> get serializer => _$HomeDeliverySerializer();
}

class _$HomeDeliverySerializer implements PrimitiveSerializer<HomeDelivery> {
  @override
  final Iterable<Type> types = const [HomeDelivery, _$HomeDelivery];

  @override
  final String wireName = r'HomeDelivery';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HomeDelivery object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
    yield r'fee';
    yield serializers.serialize(
      object.fee,
      specifiedType: const FullType(int),
    );
    yield r'radius_km';
    yield serializers.serialize(
      object.radiusKm,
      specifiedType: const FullType(num),
    );
    yield r'radius_is_default';
    yield serializers.serialize(
      object.radiusIsDefault,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HomeDelivery object, {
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
    required HomeDeliveryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        case r'fee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.fee = valueDes;
          break;
        case r'radius_km':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.radiusKm = valueDes;
          break;
        case r'radius_is_default':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.radiusIsDefault = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HomeDelivery deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HomeDeliveryBuilder();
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

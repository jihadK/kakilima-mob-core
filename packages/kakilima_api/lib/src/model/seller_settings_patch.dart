//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_settings_patch.g.dart';

/// SellerSettingsPatch
///
/// Properties:
/// * [deliveryEnabled]
/// * [deliveryFee]
/// * [deliveryRadiusKm]
/// * [showContact]
@BuiltValue()
abstract class SellerSettingsPatch
    implements Built<SellerSettingsPatch, SellerSettingsPatchBuilder> {
  @BuiltValueField(wireName: r'delivery_enabled')
  bool? get deliveryEnabled;

  @BuiltValueField(wireName: r'delivery_fee')
  int? get deliveryFee;

  @BuiltValueField(wireName: r'delivery_radius_km')
  num? get deliveryRadiusKm;

  @BuiltValueField(wireName: r'show_contact')
  bool? get showContact;

  SellerSettingsPatch._();

  factory SellerSettingsPatch([void updates(SellerSettingsPatchBuilder b)]) =
      _$SellerSettingsPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerSettingsPatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerSettingsPatch> get serializer =>
      _$SellerSettingsPatchSerializer();
}

class _$SellerSettingsPatchSerializer
    implements PrimitiveSerializer<SellerSettingsPatch> {
  @override
  final Iterable<Type> types = const [
    SellerSettingsPatch,
    _$SellerSettingsPatch
  ];

  @override
  final String wireName = r'SellerSettingsPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerSettingsPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.deliveryEnabled != null) {
      yield r'delivery_enabled';
      yield serializers.serialize(
        object.deliveryEnabled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.deliveryFee != null) {
      yield r'delivery_fee';
      yield serializers.serialize(
        object.deliveryFee,
        specifiedType: const FullType(int),
      );
    }
    if (object.deliveryRadiusKm != null) {
      yield r'delivery_radius_km';
      yield serializers.serialize(
        object.deliveryRadiusKm,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.showContact != null) {
      yield r'show_contact';
      yield serializers.serialize(
        object.showContact,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerSettingsPatch object, {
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
    required SellerSettingsPatchBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'delivery_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.deliveryEnabled = valueDes;
          break;
        case r'delivery_fee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.deliveryFee = valueDes;
          break;
        case r'delivery_radius_km':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.deliveryRadiusKm = valueDes;
          break;
        case r'show_contact':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.showContact = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SellerSettingsPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerSettingsPatchBuilder();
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

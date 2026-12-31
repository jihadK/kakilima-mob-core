//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_delivery.g.dart';

/// SellerDelivery
///
/// Properties:
/// * [enabled] - Pedagang melayani antar.
/// * [availableNow] - `LIVE` + BERJUALAN + sakelar \"Bisa antar sekarang\" menyala.
/// * [fee] - Ongkir Rupiah bila `enabled`.
/// * [radiusKm] - Radius antar bila `enabled` (kosong di profil → `pesanan.radius_antar_default_km`).
/// * [availableHere] - `available_now` dan pusat pembeli dalam radius antar (AT3-10); `null` bila `lat`/`lng` tidak dikirim.
/// * [label] - \"Bisa diantar · Ongkir Rp5.000\" / \"Hanya ambil sendiri\" saat `LIVE`; `null` bila tidak berjualan (baris antar tidak tampil).
@BuiltValue()
abstract class SellerDelivery
    implements Built<SellerDelivery, SellerDeliveryBuilder> {
  /// Pedagang melayani antar.
  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  /// `LIVE` + BERJUALAN + sakelar \"Bisa antar sekarang\" menyala.
  @BuiltValueField(wireName: r'available_now')
  bool get availableNow;

  /// Ongkir Rupiah bila `enabled`.
  @BuiltValueField(wireName: r'fee')
  int? get fee;

  /// Radius antar bila `enabled` (kosong di profil → `pesanan.radius_antar_default_km`).
  @BuiltValueField(wireName: r'radius_km')
  num? get radiusKm;

  /// `available_now` dan pusat pembeli dalam radius antar (AT3-10); `null` bila `lat`/`lng` tidak dikirim.
  @BuiltValueField(wireName: r'available_here')
  bool? get availableHere;

  /// \"Bisa diantar · Ongkir Rp5.000\" / \"Hanya ambil sendiri\" saat `LIVE`; `null` bila tidak berjualan (baris antar tidak tampil).
  @BuiltValueField(wireName: r'label')
  String? get label;

  SellerDelivery._();

  factory SellerDelivery([void updates(SellerDeliveryBuilder b)]) =
      _$SellerDelivery;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerDeliveryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerDelivery> get serializer =>
      _$SellerDeliverySerializer();
}

class _$SellerDeliverySerializer
    implements PrimitiveSerializer<SellerDelivery> {
  @override
  final Iterable<Type> types = const [SellerDelivery, _$SellerDelivery];

  @override
  final String wireName = r'SellerDelivery';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerDelivery object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
    yield r'available_now';
    yield serializers.serialize(
      object.availableNow,
      specifiedType: const FullType(bool),
    );
    yield r'fee';
    yield object.fee == null
        ? null
        : serializers.serialize(
            object.fee,
            specifiedType: const FullType.nullable(int),
          );
    yield r'radius_km';
    yield object.radiusKm == null
        ? null
        : serializers.serialize(
            object.radiusKm,
            specifiedType: const FullType.nullable(num),
          );
    yield r'available_here';
    yield object.availableHere == null
        ? null
        : serializers.serialize(
            object.availableHere,
            specifiedType: const FullType.nullable(bool),
          );
    yield r'label';
    yield object.label == null
        ? null
        : serializers.serialize(
            object.label,
            specifiedType: const FullType.nullable(String),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerDelivery object, {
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
    required SellerDeliveryBuilder result,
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
        case r'available_now':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.availableNow = valueDes;
          break;
        case r'fee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.fee = valueDes;
          break;
        case r'radius_km':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.radiusKm = valueDes;
          break;
        case r'available_here':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.availableHere = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
  SellerDelivery deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerDeliveryBuilder();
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

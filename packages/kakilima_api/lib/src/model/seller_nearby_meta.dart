//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/lat_lng.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_nearby_meta.g.dart';

/// SellerNearbyMeta
///
/// Properties:
/// * [center] - Pusat yang dipakai, dibulatkan 3 desimal (AT3-17).
/// * [radiusKm] - Radius yang dipakai (setelah default / dipotong ke batas).
/// * [radiusMaxKm] - 2 × `cari.radius_default_km`.
/// * [count]
/// * [limit] - Batas baris per permintaan (50).
/// * [hasMore] - Ada lebih dari `limit` lapak → app menampilkan \"Menampilkan 50 terdekat — perkecil radius atau tambah kata kunci\".
/// * [refreshAfterS] - Interval polling (AT3-19) — app memanggil ulang hanya bila ada `LIVE` Keliling di hasil dan layar terbuka.
/// * [serverTime] - Waktu server dengan offset zona `X-Timezone`.
@BuiltValue()
abstract class SellerNearbyMeta
    implements Built<SellerNearbyMeta, SellerNearbyMetaBuilder> {
  /// Pusat yang dipakai, dibulatkan 3 desimal (AT3-17).
  @BuiltValueField(wireName: r'center')
  LatLng get center;

  /// Radius yang dipakai (setelah default / dipotong ke batas).
  @BuiltValueField(wireName: r'radius_km')
  num get radiusKm;

  /// 2 × `cari.radius_default_km`.
  @BuiltValueField(wireName: r'radius_max_km')
  num get radiusMaxKm;

  @BuiltValueField(wireName: r'count')
  int get count;

  /// Batas baris per permintaan (50).
  @BuiltValueField(wireName: r'limit')
  int get limit;

  /// Ada lebih dari `limit` lapak → app menampilkan \"Menampilkan 50 terdekat — perkecil radius atau tambah kata kunci\".
  @BuiltValueField(wireName: r'has_more')
  bool get hasMore;

  /// Interval polling (AT3-19) — app memanggil ulang hanya bila ada `LIVE` Keliling di hasil dan layar terbuka.
  @BuiltValueField(wireName: r'refresh_after_s')
  int get refreshAfterS;

  /// Waktu server dengan offset zona `X-Timezone`.
  @BuiltValueField(wireName: r'server_time')
  DateTime get serverTime;

  SellerNearbyMeta._();

  factory SellerNearbyMeta([void updates(SellerNearbyMetaBuilder b)]) =
      _$SellerNearbyMeta;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerNearbyMetaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerNearbyMeta> get serializer =>
      _$SellerNearbyMetaSerializer();
}

class _$SellerNearbyMetaSerializer
    implements PrimitiveSerializer<SellerNearbyMeta> {
  @override
  final Iterable<Type> types = const [SellerNearbyMeta, _$SellerNearbyMeta];

  @override
  final String wireName = r'SellerNearbyMeta';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerNearbyMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'center';
    yield serializers.serialize(
      object.center,
      specifiedType: const FullType(LatLng),
    );
    yield r'radius_km';
    yield serializers.serialize(
      object.radiusKm,
      specifiedType: const FullType(num),
    );
    yield r'radius_max_km';
    yield serializers.serialize(
      object.radiusMaxKm,
      specifiedType: const FullType(num),
    );
    yield r'count';
    yield serializers.serialize(
      object.count,
      specifiedType: const FullType(int),
    );
    yield r'limit';
    yield serializers.serialize(
      object.limit,
      specifiedType: const FullType(int),
    );
    yield r'has_more';
    yield serializers.serialize(
      object.hasMore,
      specifiedType: const FullType(bool),
    );
    yield r'refresh_after_s';
    yield serializers.serialize(
      object.refreshAfterS,
      specifiedType: const FullType(int),
    );
    yield r'server_time';
    yield serializers.serialize(
      object.serverTime,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerNearbyMeta object, {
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
    required SellerNearbyMetaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'center':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LatLng),
          ) as LatLng;
          result.center.replace(valueDes);
          break;
        case r'radius_km':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.radiusKm = valueDes;
          break;
        case r'radius_max_km':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.radiusMaxKm = valueDes;
          break;
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.count = valueDes;
          break;
        case r'limit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.limit = valueDes;
          break;
        case r'has_more':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.hasMore = valueDes;
          break;
        case r'refresh_after_s':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.refreshAfterS = valueDes;
          break;
        case r'server_time':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.serverTime = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SellerNearbyMeta deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerNearbyMetaBuilder();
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

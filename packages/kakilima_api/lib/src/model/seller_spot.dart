//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/spot_schedule.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_spot.g.dart';

/// SellerSpot
///
/// Properties:
/// * [id]
/// * [name]
/// * [address]
/// * [landmark]
/// * [areaLabel] - Seperti `SpotRef.area_label` (AT3-23).
/// * [photoUrl] - Salinan publik foto tempat 640 px (`media/spots/{acak}_640.jpg`, AT2-26, KPT-158); `null` bila belum ada salinan.
/// * [lat]
/// * [lng]
/// * [distanceM] - Sejak 0.5.1. Jarak kira-kira (meter, bilangan bulat) dari posisi pembeli yang sudah dibulatkan 3 desimal (AT3-17) ke tempat ini; `null` bila permintaan tanpa `lat`/`lng`.
/// * [isCurrent] - Tempat yang sedang dipakai sesi Mangkal (`LIVE`).
/// * [schedules]
/// * [scheduleLabel] - Ringkasan jadwal (\"Sen–Jum 16.00–21.00\"), atau \"Jadwal tidak tetap\" bila kosong (AT3-12).
/// * [isToday] - Ada jadwal hari ini (jam lapak).
@BuiltValue()
abstract class SellerSpot implements Built<SellerSpot, SellerSpotBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'address')
  String? get address;

  @BuiltValueField(wireName: r'landmark')
  String? get landmark;

  /// Seperti `SpotRef.area_label` (AT3-23).
  @BuiltValueField(wireName: r'area_label')
  String? get areaLabel;

  /// Salinan publik foto tempat 640 px (`media/spots/{acak}_640.jpg`, AT2-26, KPT-158); `null` bila belum ada salinan.
  @BuiltValueField(wireName: r'photo_url')
  String? get photoUrl;

  @BuiltValueField(wireName: r'lat')
  num get lat;

  @BuiltValueField(wireName: r'lng')
  num get lng;

  /// Sejak 0.5.1. Jarak kira-kira (meter, bilangan bulat) dari posisi pembeli yang sudah dibulatkan 3 desimal (AT3-17) ke tempat ini; `null` bila permintaan tanpa `lat`/`lng`.
  @BuiltValueField(wireName: r'distance_m')
  int? get distanceM;

  /// Tempat yang sedang dipakai sesi Mangkal (`LIVE`).
  @BuiltValueField(wireName: r'is_current')
  bool get isCurrent;

  @BuiltValueField(wireName: r'schedules')
  BuiltList<SpotSchedule> get schedules;

  /// Ringkasan jadwal (\"Sen–Jum 16.00–21.00\"), atau \"Jadwal tidak tetap\" bila kosong (AT3-12).
  @BuiltValueField(wireName: r'schedule_label')
  String get scheduleLabel;

  /// Ada jadwal hari ini (jam lapak).
  @BuiltValueField(wireName: r'is_today')
  bool get isToday;

  SellerSpot._();

  factory SellerSpot([void updates(SellerSpotBuilder b)]) = _$SellerSpot;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerSpotBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerSpot> get serializer => _$SellerSpotSerializer();
}

class _$SellerSpotSerializer implements PrimitiveSerializer<SellerSpot> {
  @override
  final Iterable<Type> types = const [SellerSpot, _$SellerSpot];

  @override
  final String wireName = r'SellerSpot';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerSpot object, {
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
    yield r'address';
    yield object.address == null
        ? null
        : serializers.serialize(
            object.address,
            specifiedType: const FullType.nullable(String),
          );
    yield r'landmark';
    yield object.landmark == null
        ? null
        : serializers.serialize(
            object.landmark,
            specifiedType: const FullType.nullable(String),
          );
    yield r'area_label';
    yield object.areaLabel == null
        ? null
        : serializers.serialize(
            object.areaLabel,
            specifiedType: const FullType.nullable(String),
          );
    yield r'photo_url';
    yield object.photoUrl == null
        ? null
        : serializers.serialize(
            object.photoUrl,
            specifiedType: const FullType.nullable(String),
          );
    yield r'lat';
    yield serializers.serialize(
      object.lat,
      specifiedType: const FullType(num),
    );
    yield r'lng';
    yield serializers.serialize(
      object.lng,
      specifiedType: const FullType(num),
    );
    yield r'distance_m';
    yield object.distanceM == null
        ? null
        : serializers.serialize(
            object.distanceM,
            specifiedType: const FullType.nullable(int),
          );
    yield r'is_current';
    yield serializers.serialize(
      object.isCurrent,
      specifiedType: const FullType(bool),
    );
    yield r'schedules';
    yield serializers.serialize(
      object.schedules,
      specifiedType: const FullType(BuiltList, [FullType(SpotSchedule)]),
    );
    yield r'schedule_label';
    yield serializers.serialize(
      object.scheduleLabel,
      specifiedType: const FullType(String),
    );
    yield r'is_today';
    yield serializers.serialize(
      object.isToday,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerSpot object, {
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
    required SellerSpotBuilder result,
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
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.address = valueDes;
          break;
        case r'landmark':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.landmark = valueDes;
          break;
        case r'area_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.areaLabel = valueDes;
          break;
        case r'photo_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.photoUrl = valueDes;
          break;
        case r'lat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.lat = valueDes;
          break;
        case r'lng':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.lng = valueDes;
          break;
        case r'distance_m':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.distanceM = valueDes;
          break;
        case r'is_current':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isCurrent = valueDes;
          break;
        case r'schedules':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(SpotSchedule)]),
          ) as BuiltList<SpotSchedule>;
          result.schedules.replace(valueDes);
          break;
        case r'schedule_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.scheduleLabel = valueDes;
          break;
        case r'is_today':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isToday = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SellerSpot deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerSpotBuilder();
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

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/own_spot_schedule.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'own_spot.g.dart';

/// OwnSpot
///
/// Properties:
/// * [id]
/// * [name]
/// * [address]
/// * [landmark]
/// * [updatedAt] - Dikirim kembali sebagai kunci optimistik di E48/E50 (`VersionStamp`); jadwal baru juga memperbaruinya.
/// * [photoUrl] - Salinan publik foto tempat 640 px (`media/spots/{acak}_640.jpg`, AT2-26); `null` bila belum ada.
/// * [lat]
/// * [lng]
/// * [areaLabel]
/// * [isPrimary]
/// * [isCurrent] - Sedang dipakai sesi Mangkal (tidak bisa dihapus).
/// * [lastUsedAt]
/// * [schedules]
/// * [scheduleLabel] - Ringkasan (\"Sen–Jum 16.00–21.00\"), atau \"Jadwal tidak tetap\" bila kosong.
/// * [updatedByAdmin]
@BuiltValue()
abstract class OwnSpot implements Built<OwnSpot, OwnSpotBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'address')
  String? get address;

  @BuiltValueField(wireName: r'landmark')
  String? get landmark;

  /// Dikirim kembali sebagai kunci optimistik di E48/E50 (`VersionStamp`); jadwal baru juga memperbaruinya.
  @BuiltValueField(wireName: r'updated_at')
  DateTime get updatedAt;

  /// Salinan publik foto tempat 640 px (`media/spots/{acak}_640.jpg`, AT2-26); `null` bila belum ada.
  @BuiltValueField(wireName: r'photo_url')
  String? get photoUrl;

  @BuiltValueField(wireName: r'lat')
  num get lat;

  @BuiltValueField(wireName: r'lng')
  num get lng;

  @BuiltValueField(wireName: r'area_label')
  String? get areaLabel;

  @BuiltValueField(wireName: r'is_primary')
  bool get isPrimary;

  /// Sedang dipakai sesi Mangkal (tidak bisa dihapus).
  @BuiltValueField(wireName: r'is_current')
  bool get isCurrent;

  @BuiltValueField(wireName: r'last_used_at')
  DateTime? get lastUsedAt;

  @BuiltValueField(wireName: r'schedules')
  BuiltList<OwnSpotSchedule> get schedules;

  /// Ringkasan (\"Sen–Jum 16.00–21.00\"), atau \"Jadwal tidak tetap\" bila kosong.
  @BuiltValueField(wireName: r'schedule_label')
  String get scheduleLabel;

  @BuiltValueField(wireName: r'updated_by_admin')
  bool get updatedByAdmin;

  OwnSpot._();

  factory OwnSpot([void updates(OwnSpotBuilder b)]) = _$OwnSpot;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OwnSpotBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OwnSpot> get serializer => _$OwnSpotSerializer();
}

class _$OwnSpotSerializer implements PrimitiveSerializer<OwnSpot> {
  @override
  final Iterable<Type> types = const [OwnSpot, _$OwnSpot];

  @override
  final String wireName = r'OwnSpot';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OwnSpot object, {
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
    yield r'updated_at';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(DateTime),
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
    yield r'area_label';
    yield object.areaLabel == null
        ? null
        : serializers.serialize(
            object.areaLabel,
            specifiedType: const FullType.nullable(String),
          );
    yield r'is_primary';
    yield serializers.serialize(
      object.isPrimary,
      specifiedType: const FullType(bool),
    );
    yield r'is_current';
    yield serializers.serialize(
      object.isCurrent,
      specifiedType: const FullType(bool),
    );
    yield r'last_used_at';
    yield object.lastUsedAt == null
        ? null
        : serializers.serialize(
            object.lastUsedAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'schedules';
    yield serializers.serialize(
      object.schedules,
      specifiedType: const FullType(BuiltList, [FullType(OwnSpotSchedule)]),
    );
    yield r'schedule_label';
    yield serializers.serialize(
      object.scheduleLabel,
      specifiedType: const FullType(String),
    );
    yield r'updated_by_admin';
    yield serializers.serialize(
      object.updatedByAdmin,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OwnSpot object, {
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
    required OwnSpotBuilder result,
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
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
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
        case r'area_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.areaLabel = valueDes;
          break;
        case r'is_primary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isPrimary = valueDes;
          break;
        case r'is_current':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isCurrent = valueDes;
          break;
        case r'last_used_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.lastUsedAt = valueDes;
          break;
        case r'schedules':
          final valueDes = serializers.deserialize(
            value,
            specifiedType:
                const FullType(BuiltList, [FullType(OwnSpotSchedule)]),
          ) as BuiltList<OwnSpotSchedule>;
          result.schedules.replace(valueDes);
          break;
        case r'schedule_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.scheduleLabel = valueDes;
          break;
        case r'updated_by_admin':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.updatedByAdmin = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OwnSpot deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OwnSpotBuilder();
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

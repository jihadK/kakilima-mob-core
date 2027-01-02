//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/selling_mode.dart';
import 'package:kakilima_api/src/model/timezone_label.dart';
import 'package:kakilima_api/src/model/lat_lng.dart';
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/pending_question.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:kakilima_api/src/model/hidden_reason.dart';
import 'package:kakilima_api/src/model/session_spot.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'selling_session.g.dart';

/// Sesi jualan yang sedang berjalan (STATUS_FLOW §3, §3.1). Waktu memakai offset zona lapak.
///
/// Properties:
/// * [id]
/// * [startedAt]
/// * [sellingStatus]
/// * [sellingStatusLabel]
/// * [sellingMode]
/// * [sellingModeLabel]
/// * [statusText]
/// * [position]
/// * [locationAt] - Posisi terakhir diterima (Keliling) / tempat dipilih (Mangkal).
/// * [spot] - Tempat yang dipakai (hanya Mangkal).
/// * [geofenceRadiusM] - `lokasi.mangkal_radius_m` saat ini — radius geofence yang dipasang app.
/// * [deliveryAvailableNow] - Sakelar \"Bisa antar sekarang\" (direset ke `delivery_enabled` tiap Mulai Jualan).
/// * [deliveryToggleVisible] - Sakelar ditampilkan di kartu sesi (`delivery_enabled` dan `BERJUALAN`, AT2-30).
/// * [autoEndAt] - Sesi berakhir otomatis pada waktu ini bila tidak ada kabar (AT2-52..54).
/// * [visibleToBuyers] - Pin sedang terlihat pembeli (dihitung saat permintaan, AT2-50).
/// * [hiddenReason]
/// * [hiddenText] - Baris kuning di kartu sesi (AT2-51) beserta cara memperbaikinya; `null` bila terlihat.
/// * [pendingQuestion]
/// * [otherDeviceActive] - Posisi dari HP lain (token lain) diterima dalam 2 menit terakhir (AT2-62). Informasi saja.
/// * [timezone]
/// * [timezoneLabel]
@BuiltValue()
abstract class SellingSession
    implements Built<SellingSession, SellingSessionBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'started_at')
  DateTime get startedAt;

  @BuiltValueField(wireName: r'selling_status')
  SellingSessionSellingStatusEnum get sellingStatus;
  // enum sellingStatusEnum {  BERJUALAN,  ISTIRAHAT,  };

  @BuiltValueField(wireName: r'selling_status_label')
  String get sellingStatusLabel;

  @BuiltValueField(wireName: r'selling_mode')
  SellingMode get sellingMode;
  // enum sellingModeEnum {  KELILING,  MANGKAL,  };

  @BuiltValueField(wireName: r'selling_mode_label')
  String get sellingModeLabel;

  @BuiltValueField(wireName: r'status_text')
  String get statusText;

  @BuiltValueField(wireName: r'position')
  LatLng get position;

  /// Posisi terakhir diterima (Keliling) / tempat dipilih (Mangkal).
  @BuiltValueField(wireName: r'location_at')
  DateTime get locationAt;

  /// Tempat yang dipakai (hanya Mangkal).
  @BuiltValueField(wireName: r'spot')
  SessionSpot? get spot;

  /// `lokasi.mangkal_radius_m` saat ini — radius geofence yang dipasang app.
  @BuiltValueField(wireName: r'geofence_radius_m')
  int get geofenceRadiusM;

  /// Sakelar \"Bisa antar sekarang\" (direset ke `delivery_enabled` tiap Mulai Jualan).
  @BuiltValueField(wireName: r'delivery_available_now')
  bool get deliveryAvailableNow;

  /// Sakelar ditampilkan di kartu sesi (`delivery_enabled` dan `BERJUALAN`, AT2-30).
  @BuiltValueField(wireName: r'delivery_toggle_visible')
  bool get deliveryToggleVisible;

  /// Sesi berakhir otomatis pada waktu ini bila tidak ada kabar (AT2-52..54).
  @BuiltValueField(wireName: r'auto_end_at')
  DateTime get autoEndAt;

  /// Pin sedang terlihat pembeli (dihitung saat permintaan, AT2-50).
  @BuiltValueField(wireName: r'visible_to_buyers')
  bool get visibleToBuyers;

  @BuiltValueField(wireName: r'hidden_reason')
  HiddenReason? get hiddenReason;
  // enum hiddenReasonEnum {  LOKASI_LAMA,  BELUM_JAWAB_PINDAH,  };

  /// Baris kuning di kartu sesi (AT2-51) beserta cara memperbaikinya; `null` bila terlihat.
  @BuiltValueField(wireName: r'hidden_text')
  String? get hiddenText;

  @BuiltValueField(wireName: r'pending_question')
  PendingQuestion? get pendingQuestion;
  // enum pendingQuestionEnum {  PINDAH_TEMPAT,  };

  /// Posisi dari HP lain (token lain) diterima dalam 2 menit terakhir (AT2-62). Informasi saja.
  @BuiltValueField(wireName: r'other_device_active')
  bool get otherDeviceActive;

  @BuiltValueField(wireName: r'timezone')
  TimezoneId get timezone;
  // enum timezoneEnum {  Asia/Jakarta,  Asia/Makassar,  Asia/Jayapura,  };

  @BuiltValueField(wireName: r'timezone_label')
  TimezoneLabel get timezoneLabel;
  // enum timezoneLabelEnum {  WIB,  WITA,  WIT,  };

  SellingSession._();

  factory SellingSession([void updates(SellingSessionBuilder b)]) =
      _$SellingSession;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellingSessionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellingSession> get serializer =>
      _$SellingSessionSerializer();
}

class _$SellingSessionSerializer
    implements PrimitiveSerializer<SellingSession> {
  @override
  final Iterable<Type> types = const [SellingSession, _$SellingSession];

  @override
  final String wireName = r'SellingSession';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellingSession object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'started_at';
    yield serializers.serialize(
      object.startedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'selling_status';
    yield serializers.serialize(
      object.sellingStatus,
      specifiedType: const FullType(SellingSessionSellingStatusEnum),
    );
    yield r'selling_status_label';
    yield serializers.serialize(
      object.sellingStatusLabel,
      specifiedType: const FullType(String),
    );
    yield r'selling_mode';
    yield serializers.serialize(
      object.sellingMode,
      specifiedType: const FullType(SellingMode),
    );
    yield r'selling_mode_label';
    yield serializers.serialize(
      object.sellingModeLabel,
      specifiedType: const FullType(String),
    );
    yield r'status_text';
    yield serializers.serialize(
      object.statusText,
      specifiedType: const FullType(String),
    );
    yield r'position';
    yield serializers.serialize(
      object.position,
      specifiedType: const FullType(LatLng),
    );
    yield r'location_at';
    yield serializers.serialize(
      object.locationAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'spot';
    yield object.spot == null
        ? null
        : serializers.serialize(
            object.spot,
            specifiedType: const FullType.nullable(SessionSpot),
          );
    yield r'geofence_radius_m';
    yield serializers.serialize(
      object.geofenceRadiusM,
      specifiedType: const FullType(int),
    );
    yield r'delivery_available_now';
    yield serializers.serialize(
      object.deliveryAvailableNow,
      specifiedType: const FullType(bool),
    );
    yield r'delivery_toggle_visible';
    yield serializers.serialize(
      object.deliveryToggleVisible,
      specifiedType: const FullType(bool),
    );
    yield r'auto_end_at';
    yield serializers.serialize(
      object.autoEndAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'visible_to_buyers';
    yield serializers.serialize(
      object.visibleToBuyers,
      specifiedType: const FullType(bool),
    );
    yield r'hidden_reason';
    yield object.hiddenReason == null
        ? null
        : serializers.serialize(
            object.hiddenReason,
            specifiedType: const FullType.nullable(HiddenReason),
          );
    yield r'hidden_text';
    yield object.hiddenText == null
        ? null
        : serializers.serialize(
            object.hiddenText,
            specifiedType: const FullType.nullable(String),
          );
    yield r'pending_question';
    yield object.pendingQuestion == null
        ? null
        : serializers.serialize(
            object.pendingQuestion,
            specifiedType: const FullType.nullable(PendingQuestion),
          );
    yield r'other_device_active';
    yield serializers.serialize(
      object.otherDeviceActive,
      specifiedType: const FullType(bool),
    );
    yield r'timezone';
    yield serializers.serialize(
      object.timezone,
      specifiedType: const FullType(TimezoneId),
    );
    yield r'timezone_label';
    yield serializers.serialize(
      object.timezoneLabel,
      specifiedType: const FullType(TimezoneLabel),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellingSession object, {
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
    required SellingSessionBuilder result,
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
        case r'started_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.startedAt = valueDes;
          break;
        case r'selling_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellingSessionSellingStatusEnum),
          ) as SellingSessionSellingStatusEnum;
          result.sellingStatus = valueDes;
          break;
        case r'selling_status_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sellingStatusLabel = valueDes;
          break;
        case r'selling_mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellingMode),
          ) as SellingMode;
          result.sellingMode = valueDes;
          break;
        case r'selling_mode_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sellingModeLabel = valueDes;
          break;
        case r'status_text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.statusText = valueDes;
          break;
        case r'position':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LatLng),
          ) as LatLng;
          result.position.replace(valueDes);
          break;
        case r'location_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.locationAt = valueDes;
          break;
        case r'spot':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SessionSpot),
          ) as SessionSpot?;
          if (valueDes == null) continue;
          result.spot.replace(valueDes);
          break;
        case r'geofence_radius_m':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.geofenceRadiusM = valueDes;
          break;
        case r'delivery_available_now':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.deliveryAvailableNow = valueDes;
          break;
        case r'delivery_toggle_visible':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.deliveryToggleVisible = valueDes;
          break;
        case r'auto_end_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.autoEndAt = valueDes;
          break;
        case r'visible_to_buyers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.visibleToBuyers = valueDes;
          break;
        case r'hidden_reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(HiddenReason),
          ) as HiddenReason?;
          if (valueDes == null) continue;
          result.hiddenReason = valueDes;
          break;
        case r'hidden_text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.hiddenText = valueDes;
          break;
        case r'pending_question':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(PendingQuestion),
          ) as PendingQuestion?;
          if (valueDes == null) continue;
          result.pendingQuestion = valueDes;
          break;
        case r'other_device_active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.otherDeviceActive = valueDes;
          break;
        case r'timezone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimezoneId),
          ) as TimezoneId;
          result.timezone = valueDes;
          break;
        case r'timezone_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimezoneLabel),
          ) as TimezoneLabel;
          result.timezoneLabel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SellingSession deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellingSessionBuilder();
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

class SellingSessionSellingStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'BERJUALAN')
  static const SellingSessionSellingStatusEnum BERJUALAN =
      _$sellingSessionSellingStatusEnum_BERJUALAN;
  @BuiltValueEnumConst(wireName: r'ISTIRAHAT')
  static const SellingSessionSellingStatusEnum ISTIRAHAT =
      _$sellingSessionSellingStatusEnum_ISTIRAHAT;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const SellingSessionSellingStatusEnum unknownDefaultOpenApi =
      _$sellingSessionSellingStatusEnum_unknownDefaultOpenApi;

  static Serializer<SellingSessionSellingStatusEnum> get serializer =>
      _$sellingSessionSellingStatusEnumSerializer;

  const SellingSessionSellingStatusEnum._(String name) : super(name);

  static BuiltSet<SellingSessionSellingStatusEnum> get values =>
      _$sellingSessionSellingStatusEnumValues;
  static SellingSessionSellingStatusEnum valueOf(String name) =>
      _$sellingSessionSellingStatusEnumValueOf(name);
}

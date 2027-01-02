//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/session_end_reason.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_ended.g.dart';

/// Info H28 saat OFFLINE: sesi terakhir diakhiri sistem/Admin (bukan oleh pedagang) dalam 12 jam terakhir dan belum ada sesi baru; selain itu E21 `last_session_end = null`.
///
/// Properties:
/// * [endedAt]
/// * [endReason]
/// * [text]
/// * [spotName] - Tempat yang dipakai saat sesi berakhir (Mangkal).
/// * [lastLocationAt] - Posisi terakhir diterima sebelum berakhir.
@BuiltValue()
abstract class SessionEnded
    implements Built<SessionEnded, SessionEndedBuilder> {
  @BuiltValueField(wireName: r'ended_at')
  DateTime get endedAt;

  @BuiltValueField(wireName: r'end_reason')
  SessionEndReason get endReason;
  // enum endReasonEnum {  PEDAGANG,  PINDAH_TEMPAT_BERHENTI,  AUTO_TANPA_LOKASI,  AUTO_JADWAL_SELESAI,  AUTO_MANGKAL_MAKS,  ADMIN_NONAKTIF,  AKUN_NONAKTIF,  ADMIN_HENTIKAN,  };

  @BuiltValueField(wireName: r'text')
  String get text;

  /// Tempat yang dipakai saat sesi berakhir (Mangkal).
  @BuiltValueField(wireName: r'spot_name')
  String? get spotName;

  /// Posisi terakhir diterima sebelum berakhir.
  @BuiltValueField(wireName: r'last_location_at')
  DateTime? get lastLocationAt;

  SessionEnded._();

  factory SessionEnded([void updates(SessionEndedBuilder b)]) = _$SessionEnded;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionEndedBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionEnded> get serializer => _$SessionEndedSerializer();
}

class _$SessionEndedSerializer implements PrimitiveSerializer<SessionEnded> {
  @override
  final Iterable<Type> types = const [SessionEnded, _$SessionEnded];

  @override
  final String wireName = r'SessionEnded';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionEnded object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ended_at';
    yield serializers.serialize(
      object.endedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'end_reason';
    yield serializers.serialize(
      object.endReason,
      specifiedType: const FullType(SessionEndReason),
    );
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
    yield r'spot_name';
    yield object.spotName == null
        ? null
        : serializers.serialize(
            object.spotName,
            specifiedType: const FullType.nullable(String),
          );
    yield r'last_location_at';
    yield object.lastLocationAt == null
        ? null
        : serializers.serialize(
            object.lastLocationAt,
            specifiedType: const FullType.nullable(DateTime),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionEnded object, {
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
    required SessionEndedBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ended_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.endedAt = valueDes;
          break;
        case r'end_reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SessionEndReason),
          ) as SessionEndReason;
          result.endReason = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'spot_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.spotName = valueDes;
          break;
        case r'last_location_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.lastLocationAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionEnded deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionEndedBuilder();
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

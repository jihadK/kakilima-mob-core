//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/spot_schedule_input.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'spot_schedules_body.g.dart';

/// SpotSchedulesBody
///
/// Properties:
/// * [schedules]
/// * [updatedAt] - Kunci optimistik: `updated_at` item seperti yang dimuat klien (E40/E46). Bila dikirim dan berbeda dengan yang tersimpan (diubah orang lain — pedagang di HP lain atau Admin saat pendampingan) → 409 `DATA_BERUBAH`; klien memuat ulang. Tidak dikirim = tanpa pemeriksaan. Dibandingkan sampai mikrodetik.
@BuiltValue()
abstract class SpotSchedulesBody
    implements Built<SpotSchedulesBody, SpotSchedulesBodyBuilder> {
  @BuiltValueField(wireName: r'schedules')
  BuiltList<SpotScheduleInput> get schedules;

  /// Kunci optimistik: `updated_at` item seperti yang dimuat klien (E40/E46). Bila dikirim dan berbeda dengan yang tersimpan (diubah orang lain — pedagang di HP lain atau Admin saat pendampingan) → 409 `DATA_BERUBAH`; klien memuat ulang. Tidak dikirim = tanpa pemeriksaan. Dibandingkan sampai mikrodetik.
  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  SpotSchedulesBody._();

  factory SpotSchedulesBody([void updates(SpotSchedulesBodyBuilder b)]) =
      _$SpotSchedulesBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SpotSchedulesBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SpotSchedulesBody> get serializer =>
      _$SpotSchedulesBodySerializer();
}

class _$SpotSchedulesBodySerializer
    implements PrimitiveSerializer<SpotSchedulesBody> {
  @override
  final Iterable<Type> types = const [SpotSchedulesBody, _$SpotSchedulesBody];

  @override
  final String wireName = r'SpotSchedulesBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SpotSchedulesBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'schedules';
    yield serializers.serialize(
      object.schedules,
      specifiedType: const FullType(BuiltList, [FullType(SpotScheduleInput)]),
    );
    if (object.updatedAt != null) {
      yield r'updated_at';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SpotSchedulesBody object, {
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
    required SpotSchedulesBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'schedules':
          final valueDes = serializers.deserialize(
            value,
            specifiedType:
                const FullType(BuiltList, [FullType(SpotScheduleInput)]),
          ) as BuiltList<SpotScheduleInput>;
          result.schedules.replace(valueDes);
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SpotSchedulesBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SpotSchedulesBodyBuilder();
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

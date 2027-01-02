//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/own_spot.dart';
import 'package:kakilima_api/src/model/spot_auto_removed.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'spot_save_result.g.dart';

/// SpotSaveResult
///
/// Properties:
/// * [spot]
/// * [reusedExisting] - Tempat tersimpan dalam radius dipakai (AT2-11) — \"Memakai tempat: {nama}\".
/// * [spotAutoRemoved]
@BuiltValue()
abstract class SpotSaveResult
    implements Built<SpotSaveResult, SpotSaveResultBuilder> {
  @BuiltValueField(wireName: r'spot')
  OwnSpot get spot;

  /// Tempat tersimpan dalam radius dipakai (AT2-11) — \"Memakai tempat: {nama}\".
  @BuiltValueField(wireName: r'reused_existing')
  bool get reusedExisting;

  @BuiltValueField(wireName: r'spot_auto_removed')
  SpotAutoRemoved? get spotAutoRemoved;

  SpotSaveResult._();

  factory SpotSaveResult([void updates(SpotSaveResultBuilder b)]) =
      _$SpotSaveResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SpotSaveResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SpotSaveResult> get serializer =>
      _$SpotSaveResultSerializer();
}

class _$SpotSaveResultSerializer
    implements PrimitiveSerializer<SpotSaveResult> {
  @override
  final Iterable<Type> types = const [SpotSaveResult, _$SpotSaveResult];

  @override
  final String wireName = r'SpotSaveResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SpotSaveResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'spot';
    yield serializers.serialize(
      object.spot,
      specifiedType: const FullType(OwnSpot),
    );
    yield r'reused_existing';
    yield serializers.serialize(
      object.reusedExisting,
      specifiedType: const FullType(bool),
    );
    yield r'spot_auto_removed';
    yield object.spotAutoRemoved == null
        ? null
        : serializers.serialize(
            object.spotAutoRemoved,
            specifiedType: const FullType.nullable(SpotAutoRemoved),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    SpotSaveResult object, {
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
    required SpotSaveResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'spot':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OwnSpot),
          ) as OwnSpot;
          result.spot.replace(valueDes);
          break;
        case r'reused_existing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.reusedExisting = valueDes;
          break;
        case r'spot_auto_removed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SpotAutoRemoved),
          ) as SpotAutoRemoved?;
          if (valueDes == null) continue;
          result.spotAutoRemoved.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SpotSaveResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SpotSaveResultBuilder();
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

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'spot_suggestion.g.dart';

/// Usulan tempat dari posisi sekarang. `name` cadangan server (KPT-148); app mengutamakan geocoder HP.
///
/// Properties:
/// * [name]
/// * [areaCode]
/// * [areaLabel]
/// * [lat]
/// * [lng]
@BuiltValue()
abstract class SpotSuggestion
    implements Built<SpotSuggestion, SpotSuggestionBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'area_code')
  String? get areaCode;

  @BuiltValueField(wireName: r'area_label')
  String? get areaLabel;

  @BuiltValueField(wireName: r'lat')
  num get lat;

  @BuiltValueField(wireName: r'lng')
  num get lng;

  SpotSuggestion._();

  factory SpotSuggestion([void updates(SpotSuggestionBuilder b)]) =
      _$SpotSuggestion;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SpotSuggestionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SpotSuggestion> get serializer =>
      _$SpotSuggestionSerializer();
}

class _$SpotSuggestionSerializer
    implements PrimitiveSerializer<SpotSuggestion> {
  @override
  final Iterable<Type> types = const [SpotSuggestion, _$SpotSuggestion];

  @override
  final String wireName = r'SpotSuggestion';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SpotSuggestion object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'area_code';
    yield object.areaCode == null
        ? null
        : serializers.serialize(
            object.areaCode,
            specifiedType: const FullType.nullable(String),
          );
    yield r'area_label';
    yield object.areaLabel == null
        ? null
        : serializers.serialize(
            object.areaLabel,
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
  }

  @override
  Object serialize(
    Serializers serializers,
    SpotSuggestion object, {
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
    required SpotSuggestionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'area_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.areaCode = valueDes;
          break;
        case r'area_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.areaLabel = valueDes;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SpotSuggestion deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SpotSuggestionBuilder();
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

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'new_spot_input.g.dart';

/// NewSpotInput
///
/// Properties:
/// * [name] - Kosong → nama otomatis (AT2-14).
/// * [landmark]
@BuiltValue()
abstract class NewSpotInput
    implements Built<NewSpotInput, NewSpotInputBuilder> {
  /// Kosong → nama otomatis (AT2-14).
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'landmark')
  String? get landmark;

  NewSpotInput._();

  factory NewSpotInput([void updates(NewSpotInputBuilder b)]) = _$NewSpotInput;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(NewSpotInputBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<NewSpotInput> get serializer => _$NewSpotInputSerializer();
}

class _$NewSpotInputSerializer implements PrimitiveSerializer<NewSpotInput> {
  @override
  final Iterable<Type> types = const [NewSpotInput, _$NewSpotInput];

  @override
  final String wireName = r'NewSpotInput';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    NewSpotInput object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.landmark != null) {
      yield r'landmark';
      yield serializers.serialize(
        object.landmark,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    NewSpotInput object, {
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
    required NewSpotInputBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'landmark':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.landmark = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  NewSpotInput deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = NewSpotInputBuilder();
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

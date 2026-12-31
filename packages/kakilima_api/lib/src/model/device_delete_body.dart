//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'device_delete_body.g.dart';

/// DeviceDeleteBody
///
/// Properties:
/// * [fcmToken]
@BuiltValue()
abstract class DeviceDeleteBody
    implements Built<DeviceDeleteBody, DeviceDeleteBodyBuilder> {
  @BuiltValueField(wireName: r'fcm_token')
  String get fcmToken;

  DeviceDeleteBody._();

  factory DeviceDeleteBody([void updates(DeviceDeleteBodyBuilder b)]) =
      _$DeviceDeleteBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DeviceDeleteBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DeviceDeleteBody> get serializer =>
      _$DeviceDeleteBodySerializer();
}

class _$DeviceDeleteBodySerializer
    implements PrimitiveSerializer<DeviceDeleteBody> {
  @override
  final Iterable<Type> types = const [DeviceDeleteBody, _$DeviceDeleteBody];

  @override
  final String wireName = r'DeviceDeleteBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DeviceDeleteBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'fcm_token';
    yield serializers.serialize(
      object.fcmToken,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DeviceDeleteBody object, {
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
    required DeviceDeleteBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'fcm_token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.fcmToken = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DeviceDeleteBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DeviceDeleteBodyBuilder();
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

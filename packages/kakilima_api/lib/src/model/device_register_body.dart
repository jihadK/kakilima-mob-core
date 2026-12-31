//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/app_id.dart';
import 'package:kakilima_api/src/model/device_platform.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'device_register_body.g.dart';

/// DeviceRegisterBody
///
/// Properties:
/// * [fcmToken]
/// * [platform]
/// * [app]
/// * [appVersion]
/// * [deviceName]
@BuiltValue()
abstract class DeviceRegisterBody
    implements Built<DeviceRegisterBody, DeviceRegisterBodyBuilder> {
  @BuiltValueField(wireName: r'fcm_token')
  String get fcmToken;

  @BuiltValueField(wireName: r'platform')
  DevicePlatform get platform;
  // enum platformEnum {  ANDROID,  IOS,  };

  @BuiltValueField(wireName: r'app')
  AppId get app;
  // enum appEnum {  CUSTOMER,  MERCHANT,  };

  @BuiltValueField(wireName: r'app_version')
  String get appVersion;

  @BuiltValueField(wireName: r'device_name')
  String? get deviceName;

  DeviceRegisterBody._();

  factory DeviceRegisterBody([void updates(DeviceRegisterBodyBuilder b)]) =
      _$DeviceRegisterBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DeviceRegisterBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DeviceRegisterBody> get serializer =>
      _$DeviceRegisterBodySerializer();
}

class _$DeviceRegisterBodySerializer
    implements PrimitiveSerializer<DeviceRegisterBody> {
  @override
  final Iterable<Type> types = const [DeviceRegisterBody, _$DeviceRegisterBody];

  @override
  final String wireName = r'DeviceRegisterBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DeviceRegisterBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'fcm_token';
    yield serializers.serialize(
      object.fcmToken,
      specifiedType: const FullType(String),
    );
    yield r'platform';
    yield serializers.serialize(
      object.platform,
      specifiedType: const FullType(DevicePlatform),
    );
    yield r'app';
    yield serializers.serialize(
      object.app,
      specifiedType: const FullType(AppId),
    );
    yield r'app_version';
    yield serializers.serialize(
      object.appVersion,
      specifiedType: const FullType(String),
    );
    if (object.deviceName != null) {
      yield r'device_name';
      yield serializers.serialize(
        object.deviceName,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DeviceRegisterBody object, {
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
    required DeviceRegisterBodyBuilder result,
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
        case r'platform':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DevicePlatform),
          ) as DevicePlatform;
          result.platform = valueDes;
          break;
        case r'app':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AppId),
          ) as AppId;
          result.app = valueDes;
          break;
        case r'app_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.appVersion = valueDes;
          break;
        case r'device_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.deviceName = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DeviceRegisterBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DeviceRegisterBodyBuilder();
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

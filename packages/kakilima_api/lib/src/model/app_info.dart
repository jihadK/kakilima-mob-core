//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'app_info.g.dart';

/// AppInfo
///
/// Properties:
/// * [minVersion]
/// * [latestVersion]
/// * [playStoreUrl]
/// * [otherAppStoreUrl]
/// * [supportWhatsapp] - Nomor WhatsApp Admin (E.164) dari `kontak.wa_admin`; `null` bila belum diisi.
@BuiltValue()
abstract class AppInfo implements Built<AppInfo, AppInfoBuilder> {
  @BuiltValueField(wireName: r'min_version')
  String get minVersion;

  @BuiltValueField(wireName: r'latest_version')
  String get latestVersion;

  @BuiltValueField(wireName: r'play_store_url')
  String get playStoreUrl;

  @BuiltValueField(wireName: r'other_app_store_url')
  String get otherAppStoreUrl;

  /// Nomor WhatsApp Admin (E.164) dari `kontak.wa_admin`; `null` bila belum diisi.
  @BuiltValueField(wireName: r'support_whatsapp')
  String? get supportWhatsapp;

  AppInfo._();

  factory AppInfo([void updates(AppInfoBuilder b)]) = _$AppInfo;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AppInfoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AppInfo> get serializer => _$AppInfoSerializer();
}

class _$AppInfoSerializer implements PrimitiveSerializer<AppInfo> {
  @override
  final Iterable<Type> types = const [AppInfo, _$AppInfo];

  @override
  final String wireName = r'AppInfo';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AppInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'min_version';
    yield serializers.serialize(
      object.minVersion,
      specifiedType: const FullType(String),
    );
    yield r'latest_version';
    yield serializers.serialize(
      object.latestVersion,
      specifiedType: const FullType(String),
    );
    yield r'play_store_url';
    yield serializers.serialize(
      object.playStoreUrl,
      specifiedType: const FullType(String),
    );
    yield r'other_app_store_url';
    yield serializers.serialize(
      object.otherAppStoreUrl,
      specifiedType: const FullType(String),
    );
    yield r'support_whatsapp';
    yield object.supportWhatsapp == null
        ? null
        : serializers.serialize(
            object.supportWhatsapp,
            specifiedType: const FullType.nullable(String),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    AppInfo object, {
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
    required AppInfoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'min_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.minVersion = valueDes;
          break;
        case r'latest_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.latestVersion = valueDes;
          break;
        case r'play_store_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.playStoreUrl = valueDes;
          break;
        case r'other_app_store_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.otherAppStoreUrl = valueDes;
          break;
        case r'support_whatsapp':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.supportWhatsapp = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AppInfo deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AppInfoBuilder();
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

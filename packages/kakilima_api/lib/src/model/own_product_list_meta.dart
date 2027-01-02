//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/timezone_label.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'own_product_list_meta.g.dart';

/// OwnProductListMeta
///
/// Properties:
/// * [count]
/// * [available]
/// * [unavailable]
/// * [hiddenByAdmin]
/// * [withoutPhoto]
/// * [max] - Batas produk aktif per lapak (konfigurasi, awal 200).
/// * [timezone]
/// * [timezoneLabel]
@BuiltValue()
abstract class OwnProductListMeta
    implements Built<OwnProductListMeta, OwnProductListMetaBuilder> {
  @BuiltValueField(wireName: r'count')
  int get count;

  @BuiltValueField(wireName: r'available')
  int get available;

  @BuiltValueField(wireName: r'unavailable')
  int get unavailable;

  @BuiltValueField(wireName: r'hidden_by_admin')
  int get hiddenByAdmin;

  @BuiltValueField(wireName: r'without_photo')
  int get withoutPhoto;

  /// Batas produk aktif per lapak (konfigurasi, awal 200).
  @BuiltValueField(wireName: r'max')
  int get max;

  @BuiltValueField(wireName: r'timezone')
  TimezoneId get timezone;
  // enum timezoneEnum {  Asia/Jakarta,  Asia/Makassar,  Asia/Jayapura,  };

  @BuiltValueField(wireName: r'timezone_label')
  TimezoneLabel get timezoneLabel;
  // enum timezoneLabelEnum {  WIB,  WITA,  WIT,  };

  OwnProductListMeta._();

  factory OwnProductListMeta([void updates(OwnProductListMetaBuilder b)]) =
      _$OwnProductListMeta;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OwnProductListMetaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OwnProductListMeta> get serializer =>
      _$OwnProductListMetaSerializer();
}

class _$OwnProductListMetaSerializer
    implements PrimitiveSerializer<OwnProductListMeta> {
  @override
  final Iterable<Type> types = const [OwnProductListMeta, _$OwnProductListMeta];

  @override
  final String wireName = r'OwnProductListMeta';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OwnProductListMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'count';
    yield serializers.serialize(
      object.count,
      specifiedType: const FullType(int),
    );
    yield r'available';
    yield serializers.serialize(
      object.available,
      specifiedType: const FullType(int),
    );
    yield r'unavailable';
    yield serializers.serialize(
      object.unavailable,
      specifiedType: const FullType(int),
    );
    yield r'hidden_by_admin';
    yield serializers.serialize(
      object.hiddenByAdmin,
      specifiedType: const FullType(int),
    );
    yield r'without_photo';
    yield serializers.serialize(
      object.withoutPhoto,
      specifiedType: const FullType(int),
    );
    yield r'max';
    yield serializers.serialize(
      object.max,
      specifiedType: const FullType(int),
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
    OwnProductListMeta object, {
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
    required OwnProductListMetaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.count = valueDes;
          break;
        case r'available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.available = valueDes;
          break;
        case r'unavailable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.unavailable = valueDes;
          break;
        case r'hidden_by_admin':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.hiddenByAdmin = valueDes;
          break;
        case r'without_photo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.withoutPhoto = valueDes;
          break;
        case r'max':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.max = valueDes;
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
  OwnProductListMeta deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OwnProductListMetaBuilder();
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

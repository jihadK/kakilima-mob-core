//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/notification.dart';
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/notification_list_meta.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'notification_list_response.g.dart';

/// NotificationListResponse
///
/// Properties:
/// * [data]
/// * [meta]
@BuiltValue()
abstract class NotificationListResponse
    implements
        Built<NotificationListResponse, NotificationListResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<Notification> get data;

  @BuiltValueField(wireName: r'meta')
  NotificationListMeta get meta;

  NotificationListResponse._();

  factory NotificationListResponse(
          [void updates(NotificationListResponseBuilder b)]) =
      _$NotificationListResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(NotificationListResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<NotificationListResponse> get serializer =>
      _$NotificationListResponseSerializer();
}

class _$NotificationListResponseSerializer
    implements PrimitiveSerializer<NotificationListResponse> {
  @override
  final Iterable<Type> types = const [
    NotificationListResponse,
    _$NotificationListResponse
  ];

  @override
  final String wireName = r'NotificationListResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    NotificationListResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(Notification)]),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(NotificationListMeta),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    NotificationListResponse object, {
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
    required NotificationListResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(Notification)]),
          ) as BuiltList<Notification>;
          result.data.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(NotificationListMeta),
          ) as NotificationListMeta;
          result.meta.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  NotificationListResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = NotificationListResponseBuilder();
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

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/session_location_result.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_location_response.g.dart';

/// SessionLocationResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class SessionLocationResponse
    implements Built<SessionLocationResponse, SessionLocationResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  SessionLocationResult get data;

  SessionLocationResponse._();

  factory SessionLocationResponse(
          [void updates(SessionLocationResponseBuilder b)]) =
      _$SessionLocationResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionLocationResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionLocationResponse> get serializer =>
      _$SessionLocationResponseSerializer();
}

class _$SessionLocationResponseSerializer
    implements PrimitiveSerializer<SessionLocationResponse> {
  @override
  final Iterable<Type> types = const [
    SessionLocationResponse,
    _$SessionLocationResponse
  ];

  @override
  final String wireName = r'SessionLocationResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionLocationResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(SessionLocationResult),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionLocationResponse object, {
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
    required SessionLocationResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SessionLocationResult),
          ) as SessionLocationResult;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionLocationResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionLocationResponseBuilder();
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

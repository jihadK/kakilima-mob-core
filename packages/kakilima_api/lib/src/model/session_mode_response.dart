//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/session_mode_result.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_mode_response.g.dart';

/// SessionModeResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class SessionModeResponse
    implements Built<SessionModeResponse, SessionModeResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  SessionModeResult get data;

  SessionModeResponse._();

  factory SessionModeResponse([void updates(SessionModeResponseBuilder b)]) =
      _$SessionModeResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionModeResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionModeResponse> get serializer =>
      _$SessionModeResponseSerializer();
}

class _$SessionModeResponseSerializer
    implements PrimitiveSerializer<SessionModeResponse> {
  @override
  final Iterable<Type> types = const [
    SessionModeResponse,
    _$SessionModeResponse
  ];

  @override
  final String wireName = r'SessionModeResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionModeResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(SessionModeResult),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionModeResponse object, {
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
    required SessionModeResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SessionModeResult),
          ) as SessionModeResult;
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
  SessionModeResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionModeResponseBuilder();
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

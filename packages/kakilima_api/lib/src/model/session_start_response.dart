//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/session_start_result.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_start_response.g.dart';

/// SessionStartResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class SessionStartResponse
    implements Built<SessionStartResponse, SessionStartResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  SessionStartResult get data;

  SessionStartResponse._();

  factory SessionStartResponse([void updates(SessionStartResponseBuilder b)]) =
      _$SessionStartResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionStartResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionStartResponse> get serializer =>
      _$SessionStartResponseSerializer();
}

class _$SessionStartResponseSerializer
    implements PrimitiveSerializer<SessionStartResponse> {
  @override
  final Iterable<Type> types = const [
    SessionStartResponse,
    _$SessionStartResponse
  ];

  @override
  final String wireName = r'SessionStartResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionStartResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(SessionStartResult),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionStartResponse object, {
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
    required SessionStartResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SessionStartResult),
          ) as SessionStartResult;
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
  SessionStartResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionStartResponseBuilder();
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

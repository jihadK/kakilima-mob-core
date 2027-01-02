//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/selling_session.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_data.g.dart';

/// SessionData
///
/// Properties:
/// * [session]
@BuiltValue()
abstract class SessionData implements Built<SessionData, SessionDataBuilder> {
  @BuiltValueField(wireName: r'session')
  SellingSession get session;

  SessionData._();

  factory SessionData([void updates(SessionDataBuilder b)]) = _$SessionData;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionDataBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionData> get serializer => _$SessionDataSerializer();
}

class _$SessionDataSerializer implements PrimitiveSerializer<SessionData> {
  @override
  final Iterable<Type> types = const [SessionData, _$SessionData];

  @override
  final String wireName = r'SessionData';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionData object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'session';
    yield serializers.serialize(
      object.session,
      specifiedType: const FullType(SellingSession),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionData object, {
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
    required SessionDataBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'session':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellingSession),
          ) as SellingSession;
          result.session.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionData deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionDataBuilder();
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

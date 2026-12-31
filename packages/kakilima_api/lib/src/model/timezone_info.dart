//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/timezone_label.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'timezone_info.g.dart';

/// TimezoneInfo
///
/// Properties:
/// * [id]
/// * [label]
/// * [offset]
@BuiltValue()
abstract class TimezoneInfo
    implements Built<TimezoneInfo, TimezoneInfoBuilder> {
  @BuiltValueField(wireName: r'id')
  TimezoneId get id;
  // enum idEnum {  Asia/Jakarta,  Asia/Makassar,  Asia/Jayapura,  };

  @BuiltValueField(wireName: r'label')
  TimezoneLabel get label;
  // enum labelEnum {  WIB,  WITA,  WIT,  };

  @BuiltValueField(wireName: r'offset')
  String get offset;

  TimezoneInfo._();

  factory TimezoneInfo([void updates(TimezoneInfoBuilder b)]) = _$TimezoneInfo;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TimezoneInfoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TimezoneInfo> get serializer => _$TimezoneInfoSerializer();
}

class _$TimezoneInfoSerializer implements PrimitiveSerializer<TimezoneInfo> {
  @override
  final Iterable<Type> types = const [TimezoneInfo, _$TimezoneInfo];

  @override
  final String wireName = r'TimezoneInfo';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TimezoneInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(TimezoneId),
    );
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(TimezoneLabel),
    );
    yield r'offset';
    yield serializers.serialize(
      object.offset,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TimezoneInfo object, {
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
    required TimezoneInfoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimezoneId),
          ) as TimezoneId;
          result.id = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimezoneLabel),
          ) as TimezoneLabel;
          result.label = valueDes;
          break;
        case r'offset':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.offset = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TimezoneInfo deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TimezoneInfoBuilder();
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

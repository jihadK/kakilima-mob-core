//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/seller_settings.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_settings_response.g.dart';

/// SellerSettingsResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class SellerSettingsResponse
    implements Built<SellerSettingsResponse, SellerSettingsResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  SellerSettings get data;

  SellerSettingsResponse._();

  factory SellerSettingsResponse(
          [void updates(SellerSettingsResponseBuilder b)]) =
      _$SellerSettingsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerSettingsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerSettingsResponse> get serializer =>
      _$SellerSettingsResponseSerializer();
}

class _$SellerSettingsResponseSerializer
    implements PrimitiveSerializer<SellerSettingsResponse> {
  @override
  final Iterable<Type> types = const [
    SellerSettingsResponse,
    _$SellerSettingsResponse
  ];

  @override
  final String wireName = r'SellerSettingsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerSettingsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(SellerSettings),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerSettingsResponse object, {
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
    required SellerSettingsResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellerSettings),
          ) as SellerSettings;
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
  SellerSettingsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerSettingsResponseBuilder();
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

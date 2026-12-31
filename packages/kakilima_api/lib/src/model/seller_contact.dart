//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_contact.g.dart';

/// SellerContact
///
/// Properties:
/// * [phone] - E.164.
/// * [phoneDisplay]
/// * [whatsappUrl]
@BuiltValue()
abstract class SellerContact
    implements Built<SellerContact, SellerContactBuilder> {
  /// E.164.
  @BuiltValueField(wireName: r'phone')
  String get phone;

  @BuiltValueField(wireName: r'phone_display')
  String get phoneDisplay;

  @BuiltValueField(wireName: r'whatsapp_url')
  String get whatsappUrl;

  SellerContact._();

  factory SellerContact([void updates(SellerContactBuilder b)]) =
      _$SellerContact;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerContactBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerContact> get serializer =>
      _$SellerContactSerializer();
}

class _$SellerContactSerializer implements PrimitiveSerializer<SellerContact> {
  @override
  final Iterable<Type> types = const [SellerContact, _$SellerContact];

  @override
  final String wireName = r'SellerContact';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerContact object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'phone';
    yield serializers.serialize(
      object.phone,
      specifiedType: const FullType(String),
    );
    yield r'phone_display';
    yield serializers.serialize(
      object.phoneDisplay,
      specifiedType: const FullType(String),
    );
    yield r'whatsapp_url';
    yield serializers.serialize(
      object.whatsappUrl,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SellerContact object, {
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
    required SellerContactBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'phone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.phone = valueDes;
          break;
        case r'phone_display':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.phoneDisplay = valueDes;
          break;
        case r'whatsapp_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.whatsappUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SellerContact deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerContactBuilder();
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

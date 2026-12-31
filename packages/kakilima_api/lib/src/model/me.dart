//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/seller_summary.dart';
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/role.dart';
import 'package:kakilima_api/src/model/token_scope.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'me.g.dart';

/// Me
///
/// Properties:
/// * [id]
/// * [name] - `null` sampai diisi (akun baru → H04).
/// * [phone] - E.164.
/// * [roles]
/// * [tokenScope]
/// * [tokenExpiresAt]
/// * [seller] - `null` bila akun belum punya profil pedagang.
/// * [unreadNotifications]
@BuiltValue()
abstract class Me implements Built<Me, MeBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  /// `null` sampai diisi (akun baru → H04).
  @BuiltValueField(wireName: r'name')
  String? get name;

  /// E.164.
  @BuiltValueField(wireName: r'phone')
  String get phone;

  @BuiltValueField(wireName: r'roles')
  BuiltList<Role> get roles;

  @BuiltValueField(wireName: r'token_scope')
  TokenScope get tokenScope;
  // enum tokenScopeEnum {  pembeli,  pedagang,  };

  @BuiltValueField(wireName: r'token_expires_at')
  DateTime get tokenExpiresAt;

  /// `null` bila akun belum punya profil pedagang.
  @BuiltValueField(wireName: r'seller')
  SellerSummary? get seller;

  @BuiltValueField(wireName: r'unread_notifications')
  int get unreadNotifications;

  Me._();

  factory Me([void updates(MeBuilder b)]) = _$Me;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Me> get serializer => _$MeSerializer();
}

class _$MeSerializer implements PrimitiveSerializer<Me> {
  @override
  final Iterable<Type> types = const [Me, _$Me];

  @override
  final String wireName = r'Me';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Me object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'name';
    yield object.name == null
        ? null
        : serializers.serialize(
            object.name,
            specifiedType: const FullType.nullable(String),
          );
    yield r'phone';
    yield serializers.serialize(
      object.phone,
      specifiedType: const FullType(String),
    );
    yield r'roles';
    yield serializers.serialize(
      object.roles,
      specifiedType: const FullType(BuiltList, [FullType(Role)]),
    );
    yield r'token_scope';
    yield serializers.serialize(
      object.tokenScope,
      specifiedType: const FullType(TokenScope),
    );
    yield r'token_expires_at';
    yield serializers.serialize(
      object.tokenExpiresAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'seller';
    yield object.seller == null
        ? null
        : serializers.serialize(
            object.seller,
            specifiedType: const FullType.nullable(SellerSummary),
          );
    yield r'unread_notifications';
    yield serializers.serialize(
      object.unreadNotifications,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Me object, {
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
    required MeBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'phone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.phone = valueDes;
          break;
        case r'roles':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(Role)]),
          ) as BuiltList<Role>;
          result.roles.replace(valueDes);
          break;
        case r'token_scope':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TokenScope),
          ) as TokenScope;
          result.tokenScope = valueDes;
          break;
        case r'token_expires_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.tokenExpiresAt = valueDes;
          break;
        case r'seller':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SellerSummary),
          ) as SellerSummary?;
          if (valueDes == null) continue;
          result.seller.replace(valueDes);
          break;
        case r'unread_notifications':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.unreadNotifications = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Me deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MeBuilder();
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

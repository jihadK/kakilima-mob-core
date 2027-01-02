//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/selling_mode.dart';
import 'package:kakilima_api/src/model/timezone_label.dart';
import 'package:kakilima_api/src/model/selling_status.dart';
import 'package:kakilima_api/src/model/products_summary.dart';
import 'package:kakilima_api/src/model/selling_session.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:kakilima_api/src/model/session_ended.dart';
import 'package:kakilima_api/src/model/home_delivery.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seller_home.g.dart';

/// SellerHome
///
/// Properties:
/// * [sellingStatus]
/// * [sellingStatusLabel]
/// * [session]
/// * [lastSessionEnd] - Sesi terakhir diakhiri sistem/Admin dan belum ada sesi baru; selain itu `null`.
/// * [delivery]
/// * [showContact]
/// * [productsSummary]
/// * [spotsCount]
/// * [lastSellingMode]
/// * [timezone]
/// * [timezoneLabel]
@BuiltValue()
abstract class SellerHome implements Built<SellerHome, SellerHomeBuilder> {
  @BuiltValueField(wireName: r'selling_status')
  SellingStatus get sellingStatus;
  // enum sellingStatusEnum {  OFFLINE,  BERJUALAN,  ISTIRAHAT,  };

  @BuiltValueField(wireName: r'selling_status_label')
  String get sellingStatusLabel;

  @BuiltValueField(wireName: r'session')
  SellingSession? get session;

  /// Sesi terakhir diakhiri sistem/Admin dan belum ada sesi baru; selain itu `null`.
  @BuiltValueField(wireName: r'last_session_end')
  SessionEnded? get lastSessionEnd;

  @BuiltValueField(wireName: r'delivery')
  HomeDelivery get delivery;

  @BuiltValueField(wireName: r'show_contact')
  bool get showContact;

  @BuiltValueField(wireName: r'products_summary')
  ProductsSummary get productsSummary;

  @BuiltValueField(wireName: r'spots_count')
  int get spotsCount;

  @BuiltValueField(wireName: r'last_selling_mode')
  SellingMode? get lastSellingMode;
  // enum lastSellingModeEnum {  KELILING,  MANGKAL,  };

  @BuiltValueField(wireName: r'timezone')
  TimezoneId get timezone;
  // enum timezoneEnum {  Asia/Jakarta,  Asia/Makassar,  Asia/Jayapura,  };

  @BuiltValueField(wireName: r'timezone_label')
  TimezoneLabel get timezoneLabel;
  // enum timezoneLabelEnum {  WIB,  WITA,  WIT,  };

  SellerHome._();

  factory SellerHome([void updates(SellerHomeBuilder b)]) = _$SellerHome;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SellerHomeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SellerHome> get serializer => _$SellerHomeSerializer();
}

class _$SellerHomeSerializer implements PrimitiveSerializer<SellerHome> {
  @override
  final Iterable<Type> types = const [SellerHome, _$SellerHome];

  @override
  final String wireName = r'SellerHome';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SellerHome object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'selling_status';
    yield serializers.serialize(
      object.sellingStatus,
      specifiedType: const FullType(SellingStatus),
    );
    yield r'selling_status_label';
    yield serializers.serialize(
      object.sellingStatusLabel,
      specifiedType: const FullType(String),
    );
    yield r'session';
    yield object.session == null
        ? null
        : serializers.serialize(
            object.session,
            specifiedType: const FullType.nullable(SellingSession),
          );
    yield r'last_session_end';
    yield object.lastSessionEnd == null
        ? null
        : serializers.serialize(
            object.lastSessionEnd,
            specifiedType: const FullType.nullable(SessionEnded),
          );
    yield r'delivery';
    yield serializers.serialize(
      object.delivery,
      specifiedType: const FullType(HomeDelivery),
    );
    yield r'show_contact';
    yield serializers.serialize(
      object.showContact,
      specifiedType: const FullType(bool),
    );
    yield r'products_summary';
    yield serializers.serialize(
      object.productsSummary,
      specifiedType: const FullType(ProductsSummary),
    );
    yield r'spots_count';
    yield serializers.serialize(
      object.spotsCount,
      specifiedType: const FullType(int),
    );
    yield r'last_selling_mode';
    yield object.lastSellingMode == null
        ? null
        : serializers.serialize(
            object.lastSellingMode,
            specifiedType: const FullType.nullable(SellingMode),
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
    SellerHome object, {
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
    required SellerHomeBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'selling_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SellingStatus),
          ) as SellingStatus;
          result.sellingStatus = valueDes;
          break;
        case r'selling_status_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sellingStatusLabel = valueDes;
          break;
        case r'session':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SellingSession),
          ) as SellingSession?;
          if (valueDes == null) continue;
          result.session.replace(valueDes);
          break;
        case r'last_session_end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SessionEnded),
          ) as SessionEnded?;
          if (valueDes == null) continue;
          result.lastSessionEnd.replace(valueDes);
          break;
        case r'delivery':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(HomeDelivery),
          ) as HomeDelivery;
          result.delivery.replace(valueDes);
          break;
        case r'show_contact':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.showContact = valueDes;
          break;
        case r'products_summary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductsSummary),
          ) as ProductsSummary;
          result.productsSummary.replace(valueDes);
          break;
        case r'spots_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.spotsCount = valueDes;
          break;
        case r'last_selling_mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SellingMode),
          ) as SellingMode?;
          if (valueDes == null) continue;
          result.lastSellingMode = valueDes;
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
  SellerHome deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SellerHomeBuilder();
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

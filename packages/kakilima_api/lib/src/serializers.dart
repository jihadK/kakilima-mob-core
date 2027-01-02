//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:kakilima_api/src/date_serializer.dart';
import 'package:kakilima_api/src/model/date.dart';

import 'package:kakilima_api/src/model/app_config.dart';
import 'package:kakilima_api/src/model/app_config_response.dart';
import 'package:kakilima_api/src/model/app_id.dart';
import 'package:kakilima_api/src/model/app_info.dart';
import 'package:kakilima_api/src/model/area.dart';
import 'package:kakilima_api/src/model/area_level.dart';
import 'package:kakilima_api/src/model/area_list_response.dart';
import 'package:kakilima_api/src/model/auth_token_data.dart';
import 'package:kakilima_api/src/model/auth_token_response.dart';
import 'package:kakilima_api/src/model/browse_category.dart';
import 'package:kakilima_api/src/model/category.dart';
import 'package:kakilima_api/src/model/category_list_response.dart';
import 'package:kakilima_api/src/model/category_ref.dart';
import 'package:kakilima_api/src/model/completion.dart';
import 'package:kakilima_api/src/model/day_time_value.dart';
import 'package:kakilima_api/src/model/delivery_now_body.dart';
import 'package:kakilima_api/src/model/device_delete_body.dart';
import 'package:kakilima_api/src/model/device_platform.dart';
import 'package:kakilima_api/src/model/device_register_body.dart';
import 'package:kakilima_api/src/model/device_registered.dart';
import 'package:kakilima_api/src/model/device_registered_response.dart';
import 'package:kakilima_api/src/model/error_code.dart';
import 'package:kakilima_api/src/model/error_response.dart';
import 'package:kakilima_api/src/model/health_response.dart';
import 'package:kakilima_api/src/model/hidden_reason.dart';
import 'package:kakilima_api/src/model/home_delivery.dart';
import 'package:kakilima_api/src/model/lat_lng.dart';
import 'package:kakilima_api/src/model/location_trigger.dart';
import 'package:kakilima_api/src/model/logout_body.dart';
import 'package:kakilima_api/src/model/me.dart';
import 'package:kakilima_api/src/model/me_response.dart';
import 'package:kakilima_api/src/model/move_answer.dart';
import 'package:kakilima_api/src/model/move_answer_body.dart';
import 'package:kakilima_api/src/model/move_answer_response.dart';
import 'package:kakilima_api/src/model/move_answer_result.dart';
import 'package:kakilima_api/src/model/needs_confirmation.dart';
import 'package:kakilima_api/src/model/new_spot_input.dart';
import 'package:kakilima_api/src/model/notification.dart';
import 'package:kakilima_api/src/model/notification_list_meta.dart';
import 'package:kakilima_api/src/model/notification_list_response.dart';
import 'package:kakilima_api/src/model/notification_target.dart';
import 'package:kakilima_api/src/model/optional_position_body.dart';
import 'package:kakilima_api/src/model/otp_channel.dart';
import 'package:kakilima_api/src/model/otp_request_body.dart';
import 'package:kakilima_api/src/model/otp_request_data.dart';
import 'package:kakilima_api/src/model/otp_request_response.dart';
import 'package:kakilima_api/src/model/otp_verify_body.dart';
import 'package:kakilima_api/src/model/own_product.dart';
import 'package:kakilima_api/src/model/own_product_list_meta.dart';
import 'package:kakilima_api/src/model/own_product_list_response.dart';
import 'package:kakilima_api/src/model/own_product_response.dart';
import 'package:kakilima_api/src/model/own_spot.dart';
import 'package:kakilima_api/src/model/own_spot_list_meta.dart';
import 'package:kakilima_api/src/model/own_spot_list_response.dart';
import 'package:kakilima_api/src/model/own_spot_response.dart';
import 'package:kakilima_api/src/model/own_spot_schedule.dart';
import 'package:kakilima_api/src/model/param_value.dart';
import 'package:kakilima_api/src/model/pending_question.dart';
import 'package:kakilima_api/src/model/presence.dart';
import 'package:kakilima_api/src/model/product.dart';
import 'package:kakilima_api/src/model/product_availability_body.dart';
import 'package:kakilima_api/src/model/product_hidden_by_admin.dart';
import 'package:kakilima_api/src/model/product_list_meta.dart';
import 'package:kakilima_api/src/model/product_list_response.dart';
import 'package:kakilima_api/src/model/product_order_body.dart';
import 'package:kakilima_api/src/model/product_photo.dart';
import 'package:kakilima_api/src/model/products_summary.dart';
import 'package:kakilima_api/src/model/reason_group.dart';
import 'package:kakilima_api/src/model/reason_option.dart';
import 'package:kakilima_api/src/model/reason_option_list_response.dart';
import 'package:kakilima_api/src/model/registration_channel.dart';
import 'package:kakilima_api/src/model/role.dart';
import 'package:kakilima_api/src/model/schedule_today.dart';
import 'package:kakilima_api/src/model/schedule_warning.dart';
import 'package:kakilima_api/src/model/seller_contact.dart';
import 'package:kakilima_api/src/model/seller_contact_response.dart';
import 'package:kakilima_api/src/model/seller_delivery.dart';
import 'package:kakilima_api/src/model/seller_detail.dart';
import 'package:kakilima_api/src/model/seller_detail_response.dart';
import 'package:kakilima_api/src/model/seller_home.dart';
import 'package:kakilima_api/src/model/seller_home_response.dart';
import 'package:kakilima_api/src/model/seller_nearby.dart';
import 'package:kakilima_api/src/model/seller_nearby_meta.dart';
import 'package:kakilima_api/src/model/seller_nearby_response.dart';
import 'package:kakilima_api/src/model/seller_registration.dart';
import 'package:kakilima_api/src/model/seller_registration_response.dart';
import 'package:kakilima_api/src/model/seller_registration_result.dart';
import 'package:kakilima_api/src/model/seller_registration_result_response.dart';
import 'package:kakilima_api/src/model/seller_settings.dart';
import 'package:kakilima_api/src/model/seller_settings_patch.dart';
import 'package:kakilima_api/src/model/seller_settings_response.dart';
import 'package:kakilima_api/src/model/seller_spot.dart';
import 'package:kakilima_api/src/model/seller_summary.dart';
import 'package:kakilima_api/src/model/seller_type.dart';
import 'package:kakilima_api/src/model/selling_mode.dart';
import 'package:kakilima_api/src/model/selling_session.dart';
import 'package:kakilima_api/src/model/selling_status.dart';
import 'package:kakilima_api/src/model/session_data.dart';
import 'package:kakilima_api/src/model/session_end_reason.dart';
import 'package:kakilima_api/src/model/session_ended.dart';
import 'package:kakilima_api/src/model/session_location_body.dart';
import 'package:kakilima_api/src/model/session_location_response.dart';
import 'package:kakilima_api/src/model/session_location_result.dart';
import 'package:kakilima_api/src/model/session_mode_body.dart';
import 'package:kakilima_api/src/model/session_mode_response.dart';
import 'package:kakilima_api/src/model/session_mode_result.dart';
import 'package:kakilima_api/src/model/session_response.dart';
import 'package:kakilima_api/src/model/session_spot.dart';
import 'package:kakilima_api/src/model/session_start_body.dart';
import 'package:kakilima_api/src/model/session_start_response.dart';
import 'package:kakilima_api/src/model/session_start_result.dart';
import 'package:kakilima_api/src/model/session_stop_response.dart';
import 'package:kakilima_api/src/model/session_stop_result.dart';
import 'package:kakilima_api/src/model/spot_auto_removed.dart';
import 'package:kakilima_api/src/model/spot_ref.dart';
import 'package:kakilima_api/src/model/spot_save_response.dart';
import 'package:kakilima_api/src/model/spot_save_result.dart';
import 'package:kakilima_api/src/model/spot_schedule.dart';
import 'package:kakilima_api/src/model/spot_schedule_input.dart';
import 'package:kakilima_api/src/model/spot_schedules_body.dart';
import 'package:kakilima_api/src/model/spot_schedules_response.dart';
import 'package:kakilima_api/src/model/spot_schedules_result.dart';
import 'package:kakilima_api/src/model/spot_suggestion.dart';
import 'package:kakilima_api/src/model/status_reason.dart';
import 'package:kakilima_api/src/model/timezone_id.dart';
import 'package:kakilima_api/src/model/timezone_info.dart';
import 'package:kakilima_api/src/model/timezone_label.dart';
import 'package:kakilima_api/src/model/token_data.dart';
import 'package:kakilima_api/src/model/token_response.dart';
import 'package:kakilima_api/src/model/token_scope.dart';
import 'package:kakilima_api/src/model/update_me_body.dart';
import 'package:kakilima_api/src/model/verification_status.dart';

part 'serializers.g.dart';

@SerializersFor([
  AppConfig,
  AppConfigResponse,
  AppId,
  AppInfo,
  Area,
  AreaLevel,
  AreaListResponse,
  AuthTokenData,
  AuthTokenResponse,
  BrowseCategory,
  Category,
  CategoryListResponse,
  CategoryRef,
  Completion,
  DayTimeValue,
  DeliveryNowBody,
  DeviceDeleteBody,
  DevicePlatform,
  DeviceRegisterBody,
  DeviceRegistered,
  DeviceRegisteredResponse,
  ErrorCode,
  ErrorResponse,
  HealthResponse,
  HiddenReason,
  HomeDelivery,
  LatLng,
  LocationTrigger,
  LogoutBody,
  Me,
  MeResponse,
  MoveAnswer,
  MoveAnswerBody,
  MoveAnswerResponse,
  MoveAnswerResult,
  NeedsConfirmation,
  NewSpotInput,
  Notification,
  NotificationListMeta,
  NotificationListResponse,
  NotificationTarget,
  OptionalPositionBody,
  OtpChannel,
  OtpRequestBody,
  OtpRequestData,
  OtpRequestResponse,
  OtpVerifyBody,
  OwnProduct,
  OwnProductListMeta,
  OwnProductListResponse,
  OwnProductResponse,
  OwnSpot,
  OwnSpotListMeta,
  OwnSpotListResponse,
  OwnSpotResponse,
  OwnSpotSchedule,
  ParamValue,
  PendingQuestion,
  Presence,
  Product,
  ProductAvailabilityBody,
  ProductHiddenByAdmin,
  ProductListMeta,
  ProductListResponse,
  ProductOrderBody,
  ProductPhoto,
  ProductsSummary,
  ReasonGroup,
  ReasonOption,
  ReasonOptionListResponse,
  RegistrationChannel,
  Role,
  ScheduleToday,
  ScheduleWarning,
  SellerContact,
  SellerContactResponse,
  SellerDelivery,
  SellerDetail,
  SellerDetailResponse,
  SellerHome,
  SellerHomeResponse,
  SellerNearby,
  SellerNearbyMeta,
  SellerNearbyResponse,
  SellerRegistration,
  SellerRegistrationResponse,
  SellerRegistrationResult,
  SellerRegistrationResultResponse,
  SellerSettings,
  SellerSettingsPatch,
  SellerSettingsResponse,
  SellerSpot,
  SellerSummary,
  SellerType,
  SellingMode,
  SellingSession,
  SellingStatus,
  SessionData,
  SessionEndReason,
  SessionEnded,
  SessionLocationBody,
  SessionLocationResponse,
  SessionLocationResult,
  SessionModeBody,
  SessionModeResponse,
  SessionModeResult,
  SessionResponse,
  SessionSpot,
  SessionStartBody,
  SessionStartResponse,
  SessionStartResult,
  SessionStopResponse,
  SessionStopResult,
  SpotAutoRemoved,
  SpotRef,
  SpotSaveResponse,
  SpotSaveResult,
  SpotSchedule,
  SpotScheduleInput,
  SpotSchedulesBody,
  SpotSchedulesResponse,
  SpotSchedulesResult,
  SpotSuggestion,
  StatusReason,
  TimezoneId,
  TimezoneInfo,
  TimezoneLabel,
  TokenData,
  TokenResponse,
  TokenScope,
  UpdateMeBody,
  VerificationStatus,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(SpotScheduleInput)]),
        () => ListBuilder<SpotScheduleInput>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(ParamValue)]),
        () => MapBuilder<String, ParamValue>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(OwnSpotSchedule)]),
        () => ListBuilder<OwnSpotSchedule>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TimezoneInfo)]),
        () => ListBuilder<TimezoneInfo>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Notification)]),
        () => ListBuilder<Notification>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(SellerNearby)]),
        () => ListBuilder<SellerNearby>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(SellerSpot)]),
        () => ListBuilder<SellerSpot>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Product)]),
        () => ListBuilder<Product>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Role)]),
        () => ListBuilder<Role>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Category)]),
        () => ListBuilder<Category>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(SpotSchedule)]),
        () => ListBuilder<SpotSchedule>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [
          FullType(String),
          FullType(BuiltList, [FullType(String)])
        ]),
        () => MapBuilder<String, BuiltList<String>>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(OwnSpot)]),
        () => ListBuilder<OwnSpot>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ScheduleWarning)]),
        () => ListBuilder<ScheduleWarning>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ProductPhoto)]),
        () => ListBuilder<ProductPhoto>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(int)]),
        () => ListBuilder<int>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Area)]),
        () => ListBuilder<Area>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(OwnProduct)]),
        () => ListBuilder<OwnProduct>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(String)]),
        () => ListBuilder<String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ReasonOption)]),
        () => ListBuilder<ReasonOption>(),
      )
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();

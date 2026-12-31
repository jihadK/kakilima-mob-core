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
import 'package:kakilima_api/src/model/category.dart';
import 'package:kakilima_api/src/model/category_list_response.dart';
import 'package:kakilima_api/src/model/category_ref.dart';
import 'package:kakilima_api/src/model/day_time_value.dart';
import 'package:kakilima_api/src/model/device_delete_body.dart';
import 'package:kakilima_api/src/model/device_platform.dart';
import 'package:kakilima_api/src/model/device_register_body.dart';
import 'package:kakilima_api/src/model/device_registered.dart';
import 'package:kakilima_api/src/model/device_registered_response.dart';
import 'package:kakilima_api/src/model/error_code.dart';
import 'package:kakilima_api/src/model/error_response.dart';
import 'package:kakilima_api/src/model/health_response.dart';
import 'package:kakilima_api/src/model/logout_body.dart';
import 'package:kakilima_api/src/model/me.dart';
import 'package:kakilima_api/src/model/me_response.dart';
import 'package:kakilima_api/src/model/notification.dart';
import 'package:kakilima_api/src/model/notification_list_meta.dart';
import 'package:kakilima_api/src/model/notification_list_response.dart';
import 'package:kakilima_api/src/model/notification_target.dart';
import 'package:kakilima_api/src/model/otp_channel.dart';
import 'package:kakilima_api/src/model/otp_request_body.dart';
import 'package:kakilima_api/src/model/otp_request_data.dart';
import 'package:kakilima_api/src/model/otp_request_response.dart';
import 'package:kakilima_api/src/model/otp_verify_body.dart';
import 'package:kakilima_api/src/model/param_value.dart';
import 'package:kakilima_api/src/model/reason_group.dart';
import 'package:kakilima_api/src/model/reason_option.dart';
import 'package:kakilima_api/src/model/reason_option_list_response.dart';
import 'package:kakilima_api/src/model/registration_channel.dart';
import 'package:kakilima_api/src/model/role.dart';
import 'package:kakilima_api/src/model/seller_registration.dart';
import 'package:kakilima_api/src/model/seller_registration_response.dart';
import 'package:kakilima_api/src/model/seller_registration_result.dart';
import 'package:kakilima_api/src/model/seller_registration_result_response.dart';
import 'package:kakilima_api/src/model/seller_summary.dart';
import 'package:kakilima_api/src/model/seller_type.dart';
import 'package:kakilima_api/src/model/selling_status.dart';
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
  Category,
  CategoryListResponse,
  CategoryRef,
  DayTimeValue,
  DeviceDeleteBody,
  DevicePlatform,
  DeviceRegisterBody,
  DeviceRegistered,
  DeviceRegisteredResponse,
  ErrorCode,
  ErrorResponse,
  HealthResponse,
  LogoutBody,
  Me,
  MeResponse,
  Notification,
  NotificationListMeta,
  NotificationListResponse,
  NotificationTarget,
  OtpChannel,
  OtpRequestBody,
  OtpRequestData,
  OtpRequestResponse,
  OtpVerifyBody,
  ParamValue,
  ReasonGroup,
  ReasonOption,
  ReasonOptionListResponse,
  RegistrationChannel,
  Role,
  SellerRegistration,
  SellerRegistrationResponse,
  SellerRegistrationResult,
  SellerRegistrationResultResponse,
  SellerSummary,
  SellerType,
  SellingStatus,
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
        const FullType(BuiltMap, [FullType(String), FullType(ParamValue)]),
        () => MapBuilder<String, ParamValue>(),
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
        const FullType(BuiltList, [FullType(Area)]),
        () => ListBuilder<Area>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Role)]),
        () => ListBuilder<Role>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(String)]),
        () => ListBuilder<String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Category)]),
        () => ListBuilder<Category>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ReasonOption)]),
        () => ListBuilder<ReasonOption>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [
          FullType(String),
          FullType(BuiltList, [FullType(String)])
        ]),
        () => MapBuilder<String, BuiltList<String>>(),
      )
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();

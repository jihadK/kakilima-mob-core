// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers = (Serializers().toBuilder()
      ..add(AppConfig.serializer)
      ..add(AppConfigResponse.serializer)
      ..add(AppId.serializer)
      ..add(AppInfo.serializer)
      ..add(Area.serializer)
      ..add(AreaLevel.serializer)
      ..add(AreaListResponse.serializer)
      ..add(AuthTokenData.serializer)
      ..add(AuthTokenDataTokenTypeEnum.serializer)
      ..add(AuthTokenResponse.serializer)
      ..add(BrowseCategory.serializer)
      ..add(Category.serializer)
      ..add(CategoryListResponse.serializer)
      ..add(CategoryRef.serializer)
      ..add(Completion.serializer)
      ..add(DayTimeValue.serializer)
      ..add(DeliveryNowBody.serializer)
      ..add(DeviceDeleteBody.serializer)
      ..add(DevicePlatform.serializer)
      ..add(DeviceRegisterBody.serializer)
      ..add(DeviceRegistered.serializer)
      ..add(DeviceRegisteredResponse.serializer)
      ..add(ErrorCode.serializer)
      ..add(ErrorResponse.serializer)
      ..add(HealthResponse.serializer)
      ..add(HealthResponseDbEnum.serializer)
      ..add(HealthResponseStatusEnum.serializer)
      ..add(HiddenReason.serializer)
      ..add(HomeDelivery.serializer)
      ..add(LatLng.serializer)
      ..add(LocationTrigger.serializer)
      ..add(LogoutBody.serializer)
      ..add(Me.serializer)
      ..add(MeResponse.serializer)
      ..add(MoveAnswer.serializer)
      ..add(MoveAnswerBody.serializer)
      ..add(MoveAnswerResponse.serializer)
      ..add(MoveAnswerResult.serializer)
      ..add(NeedsConfirmation.serializer)
      ..add(NewSpotInput.serializer)
      ..add(Notification.serializer)
      ..add(NotificationListMeta.serializer)
      ..add(NotificationListResponse.serializer)
      ..add(NotificationTarget.serializer)
      ..add(OptionalPositionBody.serializer)
      ..add(OtpChannel.serializer)
      ..add(OtpRequestBody.serializer)
      ..add(OtpRequestBodyChannelEnum.serializer)
      ..add(OtpRequestData.serializer)
      ..add(OtpRequestDataCodeLengthEnum.serializer)
      ..add(OtpRequestResponse.serializer)
      ..add(OtpVerifyBody.serializer)
      ..add(OwnProduct.serializer)
      ..add(OwnProductAvailabilityLabelEnum.serializer)
      ..add(OwnProductListMeta.serializer)
      ..add(OwnProductListResponse.serializer)
      ..add(OwnProductResponse.serializer)
      ..add(OwnSpot.serializer)
      ..add(OwnSpotListMeta.serializer)
      ..add(OwnSpotListResponse.serializer)
      ..add(OwnSpotResponse.serializer)
      ..add(OwnSpotSchedule.serializer)
      ..add(ParamValue.serializer)
      ..add(PendingQuestion.serializer)
      ..add(Presence.serializer)
      ..add(Product.serializer)
      ..add(ProductAvailabilityBody.serializer)
      ..add(ProductAvailabilityLabelEnum.serializer)
      ..add(ProductHiddenByAdmin.serializer)
      ..add(ProductListMeta.serializer)
      ..add(ProductListResponse.serializer)
      ..add(ProductOrderBody.serializer)
      ..add(ProductPhoto.serializer)
      ..add(ProductsSummary.serializer)
      ..add(ReasonGroup.serializer)
      ..add(ReasonOption.serializer)
      ..add(ReasonOptionListResponse.serializer)
      ..add(RegistrationChannel.serializer)
      ..add(Role.serializer)
      ..add(ScheduleToday.serializer)
      ..add(ScheduleWarning.serializer)
      ..add(SellerContact.serializer)
      ..add(SellerContactResponse.serializer)
      ..add(SellerDelivery.serializer)
      ..add(SellerDetail.serializer)
      ..add(SellerDetailResponse.serializer)
      ..add(SellerHome.serializer)
      ..add(SellerHomeResponse.serializer)
      ..add(SellerNearby.serializer)
      ..add(SellerNearbyMeta.serializer)
      ..add(SellerNearbyResponse.serializer)
      ..add(SellerRegistration.serializer)
      ..add(SellerRegistrationResponse.serializer)
      ..add(SellerRegistrationResult.serializer)
      ..add(SellerRegistrationResultResponse.serializer)
      ..add(SellerSettings.serializer)
      ..add(SellerSettingsPatch.serializer)
      ..add(SellerSettingsResponse.serializer)
      ..add(SellerSpot.serializer)
      ..add(SellerSummary.serializer)
      ..add(SellerType.serializer)
      ..add(SellingMode.serializer)
      ..add(SellingSession.serializer)
      ..add(SellingSessionSellingStatusEnum.serializer)
      ..add(SellingStatus.serializer)
      ..add(SessionData.serializer)
      ..add(SessionEndReason.serializer)
      ..add(SessionEnded.serializer)
      ..add(SessionLocationBody.serializer)
      ..add(SessionLocationResponse.serializer)
      ..add(SessionLocationResult.serializer)
      ..add(SessionModeBody.serializer)
      ..add(SessionModeResponse.serializer)
      ..add(SessionModeResult.serializer)
      ..add(SessionResponse.serializer)
      ..add(SessionSpot.serializer)
      ..add(SessionStartBody.serializer)
      ..add(SessionStartResponse.serializer)
      ..add(SessionStartResult.serializer)
      ..add(SessionStopResponse.serializer)
      ..add(SessionStopResult.serializer)
      ..add(SessionStopResultSellingStatusEnum.serializer)
      ..add(SpotAutoRemoved.serializer)
      ..add(SpotRef.serializer)
      ..add(SpotSaveResponse.serializer)
      ..add(SpotSaveResult.serializer)
      ..add(SpotSchedule.serializer)
      ..add(SpotScheduleInput.serializer)
      ..add(SpotSchedulesBody.serializer)
      ..add(SpotSchedulesResponse.serializer)
      ..add(SpotSchedulesResult.serializer)
      ..add(SpotSuggestion.serializer)
      ..add(StatusReason.serializer)
      ..add(TimezoneId.serializer)
      ..add(TimezoneInfo.serializer)
      ..add(TimezoneLabel.serializer)
      ..add(TokenData.serializer)
      ..add(TokenDataTokenTypeEnum.serializer)
      ..add(TokenResponse.serializer)
      ..add(TokenScope.serializer)
      ..add(UpdateMeBody.serializer)
      ..add(VerificationStatus.serializer)
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Area)]),
          () => ListBuilder<Area>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Category)]),
          () => ListBuilder<Category>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Notification)]),
          () => ListBuilder<Notification>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(OwnProduct)]),
          () => ListBuilder<OwnProduct>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(OwnSpot)]),
          () => ListBuilder<OwnSpot>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(OwnSpotSchedule)]),
          () => ListBuilder<OwnSpotSchedule>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Product)]),
          () => ListBuilder<Product>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(ProductPhoto)]),
          () => ListBuilder<ProductPhoto>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(ReasonOption)]),
          () => ListBuilder<ReasonOption>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Role)]),
          () => ListBuilder<Role>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(ScheduleWarning)]),
          () => ListBuilder<ScheduleWarning>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(SellerNearby)]),
          () => ListBuilder<SellerNearby>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(SellerSpot)]),
          () => ListBuilder<SellerSpot>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(SpotSchedule)]),
          () => ListBuilder<SpotSchedule>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(SpotScheduleInput)]),
          () => ListBuilder<SpotScheduleInput>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltMap, const [
            const FullType(String),
            const FullType(BuiltList, const [const FullType(String)])
          ]),
          () => MapBuilder<String, BuiltList<String>>())
      ..addBuilderFactory(
          const FullType(BuiltMap,
              const [const FullType(String), const FullType(ParamValue)]),
          () => MapBuilder<String, ParamValue>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(TimezoneInfo)]),
          () => ListBuilder<TimezoneInfo>()))
    .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

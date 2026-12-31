// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_nearby.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerNearby extends SellerNearby {
  @override
  final int id;
  @override
  final String businessName;
  @override
  final BrowseCategory category;
  @override
  final SellerType sellerType;
  @override
  final String sellerTypeLabel;
  @override
  final String? stallPhotoUrl;
  @override
  final Presence presence;
  @override
  final SellingStatus sellingStatus;
  @override
  final String sellingStatusLabel;
  @override
  final SellingMode? sellingMode;
  @override
  final String? sellingModeLabel;
  @override
  final LatLng position;
  @override
  final SpotRef? spot;
  @override
  final int distanceM;
  @override
  final String distanceLabel;
  @override
  final bool deliveryAvailable;
  @override
  final int? deliveryFee;
  @override
  final Completion completion;
  @override
  final BuiltList<String> matchedProducts;
  @override
  final ScheduleToday? scheduleToday;
  @override
  final TimezoneId timezone;
  @override
  final TimezoneLabel timezoneLabel;

  factory _$SellerNearby([void Function(SellerNearbyBuilder)? updates]) =>
      (SellerNearbyBuilder()..update(updates))._build();

  _$SellerNearby._(
      {required this.id,
      required this.businessName,
      required this.category,
      required this.sellerType,
      required this.sellerTypeLabel,
      this.stallPhotoUrl,
      required this.presence,
      required this.sellingStatus,
      required this.sellingStatusLabel,
      this.sellingMode,
      this.sellingModeLabel,
      required this.position,
      this.spot,
      required this.distanceM,
      required this.distanceLabel,
      required this.deliveryAvailable,
      this.deliveryFee,
      required this.completion,
      required this.matchedProducts,
      this.scheduleToday,
      required this.timezone,
      required this.timezoneLabel})
      : super._();
  @override
  SellerNearby rebuild(void Function(SellerNearbyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerNearbyBuilder toBuilder() => SellerNearbyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerNearby &&
        id == other.id &&
        businessName == other.businessName &&
        category == other.category &&
        sellerType == other.sellerType &&
        sellerTypeLabel == other.sellerTypeLabel &&
        stallPhotoUrl == other.stallPhotoUrl &&
        presence == other.presence &&
        sellingStatus == other.sellingStatus &&
        sellingStatusLabel == other.sellingStatusLabel &&
        sellingMode == other.sellingMode &&
        sellingModeLabel == other.sellingModeLabel &&
        position == other.position &&
        spot == other.spot &&
        distanceM == other.distanceM &&
        distanceLabel == other.distanceLabel &&
        deliveryAvailable == other.deliveryAvailable &&
        deliveryFee == other.deliveryFee &&
        completion == other.completion &&
        matchedProducts == other.matchedProducts &&
        scheduleToday == other.scheduleToday &&
        timezone == other.timezone &&
        timezoneLabel == other.timezoneLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, businessName.hashCode);
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, sellerType.hashCode);
    _$hash = $jc(_$hash, sellerTypeLabel.hashCode);
    _$hash = $jc(_$hash, stallPhotoUrl.hashCode);
    _$hash = $jc(_$hash, presence.hashCode);
    _$hash = $jc(_$hash, sellingStatus.hashCode);
    _$hash = $jc(_$hash, sellingStatusLabel.hashCode);
    _$hash = $jc(_$hash, sellingMode.hashCode);
    _$hash = $jc(_$hash, sellingModeLabel.hashCode);
    _$hash = $jc(_$hash, position.hashCode);
    _$hash = $jc(_$hash, spot.hashCode);
    _$hash = $jc(_$hash, distanceM.hashCode);
    _$hash = $jc(_$hash, distanceLabel.hashCode);
    _$hash = $jc(_$hash, deliveryAvailable.hashCode);
    _$hash = $jc(_$hash, deliveryFee.hashCode);
    _$hash = $jc(_$hash, completion.hashCode);
    _$hash = $jc(_$hash, matchedProducts.hashCode);
    _$hash = $jc(_$hash, scheduleToday.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, timezoneLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerNearby')
          ..add('id', id)
          ..add('businessName', businessName)
          ..add('category', category)
          ..add('sellerType', sellerType)
          ..add('sellerTypeLabel', sellerTypeLabel)
          ..add('stallPhotoUrl', stallPhotoUrl)
          ..add('presence', presence)
          ..add('sellingStatus', sellingStatus)
          ..add('sellingStatusLabel', sellingStatusLabel)
          ..add('sellingMode', sellingMode)
          ..add('sellingModeLabel', sellingModeLabel)
          ..add('position', position)
          ..add('spot', spot)
          ..add('distanceM', distanceM)
          ..add('distanceLabel', distanceLabel)
          ..add('deliveryAvailable', deliveryAvailable)
          ..add('deliveryFee', deliveryFee)
          ..add('completion', completion)
          ..add('matchedProducts', matchedProducts)
          ..add('scheduleToday', scheduleToday)
          ..add('timezone', timezone)
          ..add('timezoneLabel', timezoneLabel))
        .toString();
  }
}

class SellerNearbyBuilder
    implements Builder<SellerNearby, SellerNearbyBuilder> {
  _$SellerNearby? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _businessName;
  String? get businessName => _$this._businessName;
  set businessName(String? businessName) => _$this._businessName = businessName;

  BrowseCategoryBuilder? _category;
  BrowseCategoryBuilder get category =>
      _$this._category ??= BrowseCategoryBuilder();
  set category(BrowseCategoryBuilder? category) => _$this._category = category;

  SellerType? _sellerType;
  SellerType? get sellerType => _$this._sellerType;
  set sellerType(SellerType? sellerType) => _$this._sellerType = sellerType;

  String? _sellerTypeLabel;
  String? get sellerTypeLabel => _$this._sellerTypeLabel;
  set sellerTypeLabel(String? sellerTypeLabel) =>
      _$this._sellerTypeLabel = sellerTypeLabel;

  String? _stallPhotoUrl;
  String? get stallPhotoUrl => _$this._stallPhotoUrl;
  set stallPhotoUrl(String? stallPhotoUrl) =>
      _$this._stallPhotoUrl = stallPhotoUrl;

  Presence? _presence;
  Presence? get presence => _$this._presence;
  set presence(Presence? presence) => _$this._presence = presence;

  SellingStatus? _sellingStatus;
  SellingStatus? get sellingStatus => _$this._sellingStatus;
  set sellingStatus(SellingStatus? sellingStatus) =>
      _$this._sellingStatus = sellingStatus;

  String? _sellingStatusLabel;
  String? get sellingStatusLabel => _$this._sellingStatusLabel;
  set sellingStatusLabel(String? sellingStatusLabel) =>
      _$this._sellingStatusLabel = sellingStatusLabel;

  SellingMode? _sellingMode;
  SellingMode? get sellingMode => _$this._sellingMode;
  set sellingMode(SellingMode? sellingMode) =>
      _$this._sellingMode = sellingMode;

  String? _sellingModeLabel;
  String? get sellingModeLabel => _$this._sellingModeLabel;
  set sellingModeLabel(String? sellingModeLabel) =>
      _$this._sellingModeLabel = sellingModeLabel;

  LatLngBuilder? _position;
  LatLngBuilder get position => _$this._position ??= LatLngBuilder();
  set position(LatLngBuilder? position) => _$this._position = position;

  SpotRefBuilder? _spot;
  SpotRefBuilder get spot => _$this._spot ??= SpotRefBuilder();
  set spot(SpotRefBuilder? spot) => _$this._spot = spot;

  int? _distanceM;
  int? get distanceM => _$this._distanceM;
  set distanceM(int? distanceM) => _$this._distanceM = distanceM;

  String? _distanceLabel;
  String? get distanceLabel => _$this._distanceLabel;
  set distanceLabel(String? distanceLabel) =>
      _$this._distanceLabel = distanceLabel;

  bool? _deliveryAvailable;
  bool? get deliveryAvailable => _$this._deliveryAvailable;
  set deliveryAvailable(bool? deliveryAvailable) =>
      _$this._deliveryAvailable = deliveryAvailable;

  int? _deliveryFee;
  int? get deliveryFee => _$this._deliveryFee;
  set deliveryFee(int? deliveryFee) => _$this._deliveryFee = deliveryFee;

  CompletionBuilder? _completion;
  CompletionBuilder get completion =>
      _$this._completion ??= CompletionBuilder();
  set completion(CompletionBuilder? completion) =>
      _$this._completion = completion;

  ListBuilder<String>? _matchedProducts;
  ListBuilder<String> get matchedProducts =>
      _$this._matchedProducts ??= ListBuilder<String>();
  set matchedProducts(ListBuilder<String>? matchedProducts) =>
      _$this._matchedProducts = matchedProducts;

  ScheduleTodayBuilder? _scheduleToday;
  ScheduleTodayBuilder get scheduleToday =>
      _$this._scheduleToday ??= ScheduleTodayBuilder();
  set scheduleToday(ScheduleTodayBuilder? scheduleToday) =>
      _$this._scheduleToday = scheduleToday;

  TimezoneId? _timezone;
  TimezoneId? get timezone => _$this._timezone;
  set timezone(TimezoneId? timezone) => _$this._timezone = timezone;

  TimezoneLabel? _timezoneLabel;
  TimezoneLabel? get timezoneLabel => _$this._timezoneLabel;
  set timezoneLabel(TimezoneLabel? timezoneLabel) =>
      _$this._timezoneLabel = timezoneLabel;

  SellerNearbyBuilder() {
    SellerNearby._defaults(this);
  }

  SellerNearbyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _businessName = $v.businessName;
      _category = $v.category.toBuilder();
      _sellerType = $v.sellerType;
      _sellerTypeLabel = $v.sellerTypeLabel;
      _stallPhotoUrl = $v.stallPhotoUrl;
      _presence = $v.presence;
      _sellingStatus = $v.sellingStatus;
      _sellingStatusLabel = $v.sellingStatusLabel;
      _sellingMode = $v.sellingMode;
      _sellingModeLabel = $v.sellingModeLabel;
      _position = $v.position.toBuilder();
      _spot = $v.spot?.toBuilder();
      _distanceM = $v.distanceM;
      _distanceLabel = $v.distanceLabel;
      _deliveryAvailable = $v.deliveryAvailable;
      _deliveryFee = $v.deliveryFee;
      _completion = $v.completion.toBuilder();
      _matchedProducts = $v.matchedProducts.toBuilder();
      _scheduleToday = $v.scheduleToday?.toBuilder();
      _timezone = $v.timezone;
      _timezoneLabel = $v.timezoneLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerNearby other) {
    _$v = other as _$SellerNearby;
  }

  @override
  void update(void Function(SellerNearbyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerNearby build() => _build();

  _$SellerNearby _build() {
    _$SellerNearby _$result;
    try {
      _$result = _$v ??
          _$SellerNearby._(
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'SellerNearby', 'id'),
            businessName: BuiltValueNullFieldError.checkNotNull(
                businessName, r'SellerNearby', 'businessName'),
            category: category.build(),
            sellerType: BuiltValueNullFieldError.checkNotNull(
                sellerType, r'SellerNearby', 'sellerType'),
            sellerTypeLabel: BuiltValueNullFieldError.checkNotNull(
                sellerTypeLabel, r'SellerNearby', 'sellerTypeLabel'),
            stallPhotoUrl: stallPhotoUrl,
            presence: BuiltValueNullFieldError.checkNotNull(
                presence, r'SellerNearby', 'presence'),
            sellingStatus: BuiltValueNullFieldError.checkNotNull(
                sellingStatus, r'SellerNearby', 'sellingStatus'),
            sellingStatusLabel: BuiltValueNullFieldError.checkNotNull(
                sellingStatusLabel, r'SellerNearby', 'sellingStatusLabel'),
            sellingMode: sellingMode,
            sellingModeLabel: sellingModeLabel,
            position: position.build(),
            spot: _spot?.build(),
            distanceM: BuiltValueNullFieldError.checkNotNull(
                distanceM, r'SellerNearby', 'distanceM'),
            distanceLabel: BuiltValueNullFieldError.checkNotNull(
                distanceLabel, r'SellerNearby', 'distanceLabel'),
            deliveryAvailable: BuiltValueNullFieldError.checkNotNull(
                deliveryAvailable, r'SellerNearby', 'deliveryAvailable'),
            deliveryFee: deliveryFee,
            completion: completion.build(),
            matchedProducts: matchedProducts.build(),
            scheduleToday: _scheduleToday?.build(),
            timezone: BuiltValueNullFieldError.checkNotNull(
                timezone, r'SellerNearby', 'timezone'),
            timezoneLabel: BuiltValueNullFieldError.checkNotNull(
                timezoneLabel, r'SellerNearby', 'timezoneLabel'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'category';
        category.build();

        _$failedField = 'position';
        position.build();
        _$failedField = 'spot';
        _spot?.build();

        _$failedField = 'completion';
        completion.build();
        _$failedField = 'matchedProducts';
        matchedProducts.build();
        _$failedField = 'scheduleToday';
        _scheduleToday?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerNearby', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

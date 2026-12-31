// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_detail.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerDetail extends SellerDetail {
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
  final Presence? presence;
  @override
  final SellingStatus sellingStatus;
  @override
  final String sellingStatusLabel;
  @override
  final SellingMode? sellingMode;
  @override
  final String? sellingModeLabel;
  @override
  final String statusText;
  @override
  final LatLng? position;
  @override
  final int? distanceM;
  @override
  final String? distanceLabel;
  @override
  final SellerDelivery delivery;
  @override
  final Completion completion;
  @override
  final bool contactAvailable;
  @override
  final BuiltList<SellerSpot> spots;
  @override
  final TimezoneId timezone;
  @override
  final TimezoneLabel timezoneLabel;

  factory _$SellerDetail([void Function(SellerDetailBuilder)? updates]) =>
      (SellerDetailBuilder()..update(updates))._build();

  _$SellerDetail._(
      {required this.id,
      required this.businessName,
      required this.category,
      required this.sellerType,
      required this.sellerTypeLabel,
      this.stallPhotoUrl,
      this.presence,
      required this.sellingStatus,
      required this.sellingStatusLabel,
      this.sellingMode,
      this.sellingModeLabel,
      required this.statusText,
      this.position,
      this.distanceM,
      this.distanceLabel,
      required this.delivery,
      required this.completion,
      required this.contactAvailable,
      required this.spots,
      required this.timezone,
      required this.timezoneLabel})
      : super._();
  @override
  SellerDetail rebuild(void Function(SellerDetailBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerDetailBuilder toBuilder() => SellerDetailBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerDetail &&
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
        statusText == other.statusText &&
        position == other.position &&
        distanceM == other.distanceM &&
        distanceLabel == other.distanceLabel &&
        delivery == other.delivery &&
        completion == other.completion &&
        contactAvailable == other.contactAvailable &&
        spots == other.spots &&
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
    _$hash = $jc(_$hash, statusText.hashCode);
    _$hash = $jc(_$hash, position.hashCode);
    _$hash = $jc(_$hash, distanceM.hashCode);
    _$hash = $jc(_$hash, distanceLabel.hashCode);
    _$hash = $jc(_$hash, delivery.hashCode);
    _$hash = $jc(_$hash, completion.hashCode);
    _$hash = $jc(_$hash, contactAvailable.hashCode);
    _$hash = $jc(_$hash, spots.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, timezoneLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerDetail')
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
          ..add('statusText', statusText)
          ..add('position', position)
          ..add('distanceM', distanceM)
          ..add('distanceLabel', distanceLabel)
          ..add('delivery', delivery)
          ..add('completion', completion)
          ..add('contactAvailable', contactAvailable)
          ..add('spots', spots)
          ..add('timezone', timezone)
          ..add('timezoneLabel', timezoneLabel))
        .toString();
  }
}

class SellerDetailBuilder
    implements Builder<SellerDetail, SellerDetailBuilder> {
  _$SellerDetail? _$v;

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

  String? _statusText;
  String? get statusText => _$this._statusText;
  set statusText(String? statusText) => _$this._statusText = statusText;

  LatLngBuilder? _position;
  LatLngBuilder get position => _$this._position ??= LatLngBuilder();
  set position(LatLngBuilder? position) => _$this._position = position;

  int? _distanceM;
  int? get distanceM => _$this._distanceM;
  set distanceM(int? distanceM) => _$this._distanceM = distanceM;

  String? _distanceLabel;
  String? get distanceLabel => _$this._distanceLabel;
  set distanceLabel(String? distanceLabel) =>
      _$this._distanceLabel = distanceLabel;

  SellerDeliveryBuilder? _delivery;
  SellerDeliveryBuilder get delivery =>
      _$this._delivery ??= SellerDeliveryBuilder();
  set delivery(SellerDeliveryBuilder? delivery) => _$this._delivery = delivery;

  CompletionBuilder? _completion;
  CompletionBuilder get completion =>
      _$this._completion ??= CompletionBuilder();
  set completion(CompletionBuilder? completion) =>
      _$this._completion = completion;

  bool? _contactAvailable;
  bool? get contactAvailable => _$this._contactAvailable;
  set contactAvailable(bool? contactAvailable) =>
      _$this._contactAvailable = contactAvailable;

  ListBuilder<SellerSpot>? _spots;
  ListBuilder<SellerSpot> get spots =>
      _$this._spots ??= ListBuilder<SellerSpot>();
  set spots(ListBuilder<SellerSpot>? spots) => _$this._spots = spots;

  TimezoneId? _timezone;
  TimezoneId? get timezone => _$this._timezone;
  set timezone(TimezoneId? timezone) => _$this._timezone = timezone;

  TimezoneLabel? _timezoneLabel;
  TimezoneLabel? get timezoneLabel => _$this._timezoneLabel;
  set timezoneLabel(TimezoneLabel? timezoneLabel) =>
      _$this._timezoneLabel = timezoneLabel;

  SellerDetailBuilder() {
    SellerDetail._defaults(this);
  }

  SellerDetailBuilder get _$this {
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
      _statusText = $v.statusText;
      _position = $v.position?.toBuilder();
      _distanceM = $v.distanceM;
      _distanceLabel = $v.distanceLabel;
      _delivery = $v.delivery.toBuilder();
      _completion = $v.completion.toBuilder();
      _contactAvailable = $v.contactAvailable;
      _spots = $v.spots.toBuilder();
      _timezone = $v.timezone;
      _timezoneLabel = $v.timezoneLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerDetail other) {
    _$v = other as _$SellerDetail;
  }

  @override
  void update(void Function(SellerDetailBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerDetail build() => _build();

  _$SellerDetail _build() {
    _$SellerDetail _$result;
    try {
      _$result = _$v ??
          _$SellerDetail._(
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'SellerDetail', 'id'),
            businessName: BuiltValueNullFieldError.checkNotNull(
                businessName, r'SellerDetail', 'businessName'),
            category: category.build(),
            sellerType: BuiltValueNullFieldError.checkNotNull(
                sellerType, r'SellerDetail', 'sellerType'),
            sellerTypeLabel: BuiltValueNullFieldError.checkNotNull(
                sellerTypeLabel, r'SellerDetail', 'sellerTypeLabel'),
            stallPhotoUrl: stallPhotoUrl,
            presence: presence,
            sellingStatus: BuiltValueNullFieldError.checkNotNull(
                sellingStatus, r'SellerDetail', 'sellingStatus'),
            sellingStatusLabel: BuiltValueNullFieldError.checkNotNull(
                sellingStatusLabel, r'SellerDetail', 'sellingStatusLabel'),
            sellingMode: sellingMode,
            sellingModeLabel: sellingModeLabel,
            statusText: BuiltValueNullFieldError.checkNotNull(
                statusText, r'SellerDetail', 'statusText'),
            position: _position?.build(),
            distanceM: distanceM,
            distanceLabel: distanceLabel,
            delivery: delivery.build(),
            completion: completion.build(),
            contactAvailable: BuiltValueNullFieldError.checkNotNull(
                contactAvailable, r'SellerDetail', 'contactAvailable'),
            spots: spots.build(),
            timezone: BuiltValueNullFieldError.checkNotNull(
                timezone, r'SellerDetail', 'timezone'),
            timezoneLabel: BuiltValueNullFieldError.checkNotNull(
                timezoneLabel, r'SellerDetail', 'timezoneLabel'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'category';
        category.build();

        _$failedField = 'position';
        _position?.build();

        _$failedField = 'delivery';
        delivery.build();
        _$failedField = 'completion';
        completion.build();

        _$failedField = 'spots';
        spots.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerDetail', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_summary.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerSummary extends SellerSummary {
  @override
  final int id;
  @override
  final String businessName;
  @override
  final CategoryRef category;
  @override
  final SellerType sellerType;
  @override
  final String sellerTypeLabel;
  @override
  final RegistrationChannel registrationChannel;
  @override
  final VerificationStatus verificationStatus;
  @override
  final String verificationLabel;
  @override
  final StatusReason? statusReason;
  @override
  final SellingStatus sellingStatus;
  @override
  final bool canStartSelling;
  @override
  final bool showWelcome;
  @override
  final String stallPhotoUrl;
  @override
  final TimezoneId timezone;
  @override
  final TimezoneLabel timezoneLabel;
  @override
  final bool showContact;
  @override
  final bool deliveryEnabled;
  @override
  final bool deliveryAvailableNow;

  factory _$SellerSummary([void Function(SellerSummaryBuilder)? updates]) =>
      (SellerSummaryBuilder()..update(updates))._build();

  _$SellerSummary._(
      {required this.id,
      required this.businessName,
      required this.category,
      required this.sellerType,
      required this.sellerTypeLabel,
      required this.registrationChannel,
      required this.verificationStatus,
      required this.verificationLabel,
      this.statusReason,
      required this.sellingStatus,
      required this.canStartSelling,
      required this.showWelcome,
      required this.stallPhotoUrl,
      required this.timezone,
      required this.timezoneLabel,
      required this.showContact,
      required this.deliveryEnabled,
      required this.deliveryAvailableNow})
      : super._();
  @override
  SellerSummary rebuild(void Function(SellerSummaryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerSummaryBuilder toBuilder() => SellerSummaryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerSummary &&
        id == other.id &&
        businessName == other.businessName &&
        category == other.category &&
        sellerType == other.sellerType &&
        sellerTypeLabel == other.sellerTypeLabel &&
        registrationChannel == other.registrationChannel &&
        verificationStatus == other.verificationStatus &&
        verificationLabel == other.verificationLabel &&
        statusReason == other.statusReason &&
        sellingStatus == other.sellingStatus &&
        canStartSelling == other.canStartSelling &&
        showWelcome == other.showWelcome &&
        stallPhotoUrl == other.stallPhotoUrl &&
        timezone == other.timezone &&
        timezoneLabel == other.timezoneLabel &&
        showContact == other.showContact &&
        deliveryEnabled == other.deliveryEnabled &&
        deliveryAvailableNow == other.deliveryAvailableNow;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, businessName.hashCode);
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, sellerType.hashCode);
    _$hash = $jc(_$hash, sellerTypeLabel.hashCode);
    _$hash = $jc(_$hash, registrationChannel.hashCode);
    _$hash = $jc(_$hash, verificationStatus.hashCode);
    _$hash = $jc(_$hash, verificationLabel.hashCode);
    _$hash = $jc(_$hash, statusReason.hashCode);
    _$hash = $jc(_$hash, sellingStatus.hashCode);
    _$hash = $jc(_$hash, canStartSelling.hashCode);
    _$hash = $jc(_$hash, showWelcome.hashCode);
    _$hash = $jc(_$hash, stallPhotoUrl.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, timezoneLabel.hashCode);
    _$hash = $jc(_$hash, showContact.hashCode);
    _$hash = $jc(_$hash, deliveryEnabled.hashCode);
    _$hash = $jc(_$hash, deliveryAvailableNow.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerSummary')
          ..add('id', id)
          ..add('businessName', businessName)
          ..add('category', category)
          ..add('sellerType', sellerType)
          ..add('sellerTypeLabel', sellerTypeLabel)
          ..add('registrationChannel', registrationChannel)
          ..add('verificationStatus', verificationStatus)
          ..add('verificationLabel', verificationLabel)
          ..add('statusReason', statusReason)
          ..add('sellingStatus', sellingStatus)
          ..add('canStartSelling', canStartSelling)
          ..add('showWelcome', showWelcome)
          ..add('stallPhotoUrl', stallPhotoUrl)
          ..add('timezone', timezone)
          ..add('timezoneLabel', timezoneLabel)
          ..add('showContact', showContact)
          ..add('deliveryEnabled', deliveryEnabled)
          ..add('deliveryAvailableNow', deliveryAvailableNow))
        .toString();
  }
}

class SellerSummaryBuilder
    implements Builder<SellerSummary, SellerSummaryBuilder> {
  _$SellerSummary? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _businessName;
  String? get businessName => _$this._businessName;
  set businessName(String? businessName) => _$this._businessName = businessName;

  CategoryRefBuilder? _category;
  CategoryRefBuilder get category => _$this._category ??= CategoryRefBuilder();
  set category(CategoryRefBuilder? category) => _$this._category = category;

  SellerType? _sellerType;
  SellerType? get sellerType => _$this._sellerType;
  set sellerType(SellerType? sellerType) => _$this._sellerType = sellerType;

  String? _sellerTypeLabel;
  String? get sellerTypeLabel => _$this._sellerTypeLabel;
  set sellerTypeLabel(String? sellerTypeLabel) =>
      _$this._sellerTypeLabel = sellerTypeLabel;

  RegistrationChannel? _registrationChannel;
  RegistrationChannel? get registrationChannel => _$this._registrationChannel;
  set registrationChannel(RegistrationChannel? registrationChannel) =>
      _$this._registrationChannel = registrationChannel;

  VerificationStatus? _verificationStatus;
  VerificationStatus? get verificationStatus => _$this._verificationStatus;
  set verificationStatus(VerificationStatus? verificationStatus) =>
      _$this._verificationStatus = verificationStatus;

  String? _verificationLabel;
  String? get verificationLabel => _$this._verificationLabel;
  set verificationLabel(String? verificationLabel) =>
      _$this._verificationLabel = verificationLabel;

  StatusReasonBuilder? _statusReason;
  StatusReasonBuilder get statusReason =>
      _$this._statusReason ??= StatusReasonBuilder();
  set statusReason(StatusReasonBuilder? statusReason) =>
      _$this._statusReason = statusReason;

  SellingStatus? _sellingStatus;
  SellingStatus? get sellingStatus => _$this._sellingStatus;
  set sellingStatus(SellingStatus? sellingStatus) =>
      _$this._sellingStatus = sellingStatus;

  bool? _canStartSelling;
  bool? get canStartSelling => _$this._canStartSelling;
  set canStartSelling(bool? canStartSelling) =>
      _$this._canStartSelling = canStartSelling;

  bool? _showWelcome;
  bool? get showWelcome => _$this._showWelcome;
  set showWelcome(bool? showWelcome) => _$this._showWelcome = showWelcome;

  String? _stallPhotoUrl;
  String? get stallPhotoUrl => _$this._stallPhotoUrl;
  set stallPhotoUrl(String? stallPhotoUrl) =>
      _$this._stallPhotoUrl = stallPhotoUrl;

  TimezoneId? _timezone;
  TimezoneId? get timezone => _$this._timezone;
  set timezone(TimezoneId? timezone) => _$this._timezone = timezone;

  TimezoneLabel? _timezoneLabel;
  TimezoneLabel? get timezoneLabel => _$this._timezoneLabel;
  set timezoneLabel(TimezoneLabel? timezoneLabel) =>
      _$this._timezoneLabel = timezoneLabel;

  bool? _showContact;
  bool? get showContact => _$this._showContact;
  set showContact(bool? showContact) => _$this._showContact = showContact;

  bool? _deliveryEnabled;
  bool? get deliveryEnabled => _$this._deliveryEnabled;
  set deliveryEnabled(bool? deliveryEnabled) =>
      _$this._deliveryEnabled = deliveryEnabled;

  bool? _deliveryAvailableNow;
  bool? get deliveryAvailableNow => _$this._deliveryAvailableNow;
  set deliveryAvailableNow(bool? deliveryAvailableNow) =>
      _$this._deliveryAvailableNow = deliveryAvailableNow;

  SellerSummaryBuilder() {
    SellerSummary._defaults(this);
  }

  SellerSummaryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _businessName = $v.businessName;
      _category = $v.category.toBuilder();
      _sellerType = $v.sellerType;
      _sellerTypeLabel = $v.sellerTypeLabel;
      _registrationChannel = $v.registrationChannel;
      _verificationStatus = $v.verificationStatus;
      _verificationLabel = $v.verificationLabel;
      _statusReason = $v.statusReason?.toBuilder();
      _sellingStatus = $v.sellingStatus;
      _canStartSelling = $v.canStartSelling;
      _showWelcome = $v.showWelcome;
      _stallPhotoUrl = $v.stallPhotoUrl;
      _timezone = $v.timezone;
      _timezoneLabel = $v.timezoneLabel;
      _showContact = $v.showContact;
      _deliveryEnabled = $v.deliveryEnabled;
      _deliveryAvailableNow = $v.deliveryAvailableNow;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerSummary other) {
    _$v = other as _$SellerSummary;
  }

  @override
  void update(void Function(SellerSummaryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerSummary build() => _build();

  _$SellerSummary _build() {
    _$SellerSummary _$result;
    try {
      _$result = _$v ??
          _$SellerSummary._(
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'SellerSummary', 'id'),
            businessName: BuiltValueNullFieldError.checkNotNull(
                businessName, r'SellerSummary', 'businessName'),
            category: category.build(),
            sellerType: BuiltValueNullFieldError.checkNotNull(
                sellerType, r'SellerSummary', 'sellerType'),
            sellerTypeLabel: BuiltValueNullFieldError.checkNotNull(
                sellerTypeLabel, r'SellerSummary', 'sellerTypeLabel'),
            registrationChannel: BuiltValueNullFieldError.checkNotNull(
                registrationChannel, r'SellerSummary', 'registrationChannel'),
            verificationStatus: BuiltValueNullFieldError.checkNotNull(
                verificationStatus, r'SellerSummary', 'verificationStatus'),
            verificationLabel: BuiltValueNullFieldError.checkNotNull(
                verificationLabel, r'SellerSummary', 'verificationLabel'),
            statusReason: _statusReason?.build(),
            sellingStatus: BuiltValueNullFieldError.checkNotNull(
                sellingStatus, r'SellerSummary', 'sellingStatus'),
            canStartSelling: BuiltValueNullFieldError.checkNotNull(
                canStartSelling, r'SellerSummary', 'canStartSelling'),
            showWelcome: BuiltValueNullFieldError.checkNotNull(
                showWelcome, r'SellerSummary', 'showWelcome'),
            stallPhotoUrl: BuiltValueNullFieldError.checkNotNull(
                stallPhotoUrl, r'SellerSummary', 'stallPhotoUrl'),
            timezone: BuiltValueNullFieldError.checkNotNull(
                timezone, r'SellerSummary', 'timezone'),
            timezoneLabel: BuiltValueNullFieldError.checkNotNull(
                timezoneLabel, r'SellerSummary', 'timezoneLabel'),
            showContact: BuiltValueNullFieldError.checkNotNull(
                showContact, r'SellerSummary', 'showContact'),
            deliveryEnabled: BuiltValueNullFieldError.checkNotNull(
                deliveryEnabled, r'SellerSummary', 'deliveryEnabled'),
            deliveryAvailableNow: BuiltValueNullFieldError.checkNotNull(
                deliveryAvailableNow, r'SellerSummary', 'deliveryAvailableNow'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'category';
        category.build();

        _$failedField = 'statusReason';
        _statusReason?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerSummary', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

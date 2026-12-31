// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_registration.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerRegistration extends SellerRegistration {
  @override
  final int sellerId;
  @override
  final String businessName;
  @override
  final CategoryRef category;
  @override
  final SellerType sellerType;
  @override
  final String sellerTypeLabel;
  @override
  final String stallPhotoUrl;
  @override
  final bool hasKtpPhoto;
  @override
  final RegistrationChannel registrationChannel;
  @override
  final VerificationStatus verificationStatus;
  @override
  final String verificationLabel;
  @override
  final StatusReason? statusReason;
  @override
  final DateTime? submittedAt;
  @override
  final TimezoneId timezone;
  @override
  final TimezoneLabel timezoneLabel;

  factory _$SellerRegistration(
          [void Function(SellerRegistrationBuilder)? updates]) =>
      (SellerRegistrationBuilder()..update(updates))._build();

  _$SellerRegistration._(
      {required this.sellerId,
      required this.businessName,
      required this.category,
      required this.sellerType,
      required this.sellerTypeLabel,
      required this.stallPhotoUrl,
      required this.hasKtpPhoto,
      required this.registrationChannel,
      required this.verificationStatus,
      required this.verificationLabel,
      this.statusReason,
      this.submittedAt,
      required this.timezone,
      required this.timezoneLabel})
      : super._();
  @override
  SellerRegistration rebuild(
          void Function(SellerRegistrationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerRegistrationBuilder toBuilder() =>
      SellerRegistrationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerRegistration &&
        sellerId == other.sellerId &&
        businessName == other.businessName &&
        category == other.category &&
        sellerType == other.sellerType &&
        sellerTypeLabel == other.sellerTypeLabel &&
        stallPhotoUrl == other.stallPhotoUrl &&
        hasKtpPhoto == other.hasKtpPhoto &&
        registrationChannel == other.registrationChannel &&
        verificationStatus == other.verificationStatus &&
        verificationLabel == other.verificationLabel &&
        statusReason == other.statusReason &&
        submittedAt == other.submittedAt &&
        timezone == other.timezone &&
        timezoneLabel == other.timezoneLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sellerId.hashCode);
    _$hash = $jc(_$hash, businessName.hashCode);
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, sellerType.hashCode);
    _$hash = $jc(_$hash, sellerTypeLabel.hashCode);
    _$hash = $jc(_$hash, stallPhotoUrl.hashCode);
    _$hash = $jc(_$hash, hasKtpPhoto.hashCode);
    _$hash = $jc(_$hash, registrationChannel.hashCode);
    _$hash = $jc(_$hash, verificationStatus.hashCode);
    _$hash = $jc(_$hash, verificationLabel.hashCode);
    _$hash = $jc(_$hash, statusReason.hashCode);
    _$hash = $jc(_$hash, submittedAt.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, timezoneLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerRegistration')
          ..add('sellerId', sellerId)
          ..add('businessName', businessName)
          ..add('category', category)
          ..add('sellerType', sellerType)
          ..add('sellerTypeLabel', sellerTypeLabel)
          ..add('stallPhotoUrl', stallPhotoUrl)
          ..add('hasKtpPhoto', hasKtpPhoto)
          ..add('registrationChannel', registrationChannel)
          ..add('verificationStatus', verificationStatus)
          ..add('verificationLabel', verificationLabel)
          ..add('statusReason', statusReason)
          ..add('submittedAt', submittedAt)
          ..add('timezone', timezone)
          ..add('timezoneLabel', timezoneLabel))
        .toString();
  }
}

class SellerRegistrationBuilder
    implements Builder<SellerRegistration, SellerRegistrationBuilder> {
  _$SellerRegistration? _$v;

  int? _sellerId;
  int? get sellerId => _$this._sellerId;
  set sellerId(int? sellerId) => _$this._sellerId = sellerId;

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

  String? _stallPhotoUrl;
  String? get stallPhotoUrl => _$this._stallPhotoUrl;
  set stallPhotoUrl(String? stallPhotoUrl) =>
      _$this._stallPhotoUrl = stallPhotoUrl;

  bool? _hasKtpPhoto;
  bool? get hasKtpPhoto => _$this._hasKtpPhoto;
  set hasKtpPhoto(bool? hasKtpPhoto) => _$this._hasKtpPhoto = hasKtpPhoto;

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

  DateTime? _submittedAt;
  DateTime? get submittedAt => _$this._submittedAt;
  set submittedAt(DateTime? submittedAt) => _$this._submittedAt = submittedAt;

  TimezoneId? _timezone;
  TimezoneId? get timezone => _$this._timezone;
  set timezone(TimezoneId? timezone) => _$this._timezone = timezone;

  TimezoneLabel? _timezoneLabel;
  TimezoneLabel? get timezoneLabel => _$this._timezoneLabel;
  set timezoneLabel(TimezoneLabel? timezoneLabel) =>
      _$this._timezoneLabel = timezoneLabel;

  SellerRegistrationBuilder() {
    SellerRegistration._defaults(this);
  }

  SellerRegistrationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sellerId = $v.sellerId;
      _businessName = $v.businessName;
      _category = $v.category.toBuilder();
      _sellerType = $v.sellerType;
      _sellerTypeLabel = $v.sellerTypeLabel;
      _stallPhotoUrl = $v.stallPhotoUrl;
      _hasKtpPhoto = $v.hasKtpPhoto;
      _registrationChannel = $v.registrationChannel;
      _verificationStatus = $v.verificationStatus;
      _verificationLabel = $v.verificationLabel;
      _statusReason = $v.statusReason?.toBuilder();
      _submittedAt = $v.submittedAt;
      _timezone = $v.timezone;
      _timezoneLabel = $v.timezoneLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerRegistration other) {
    _$v = other as _$SellerRegistration;
  }

  @override
  void update(void Function(SellerRegistrationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerRegistration build() => _build();

  _$SellerRegistration _build() {
    _$SellerRegistration _$result;
    try {
      _$result = _$v ??
          _$SellerRegistration._(
            sellerId: BuiltValueNullFieldError.checkNotNull(
                sellerId, r'SellerRegistration', 'sellerId'),
            businessName: BuiltValueNullFieldError.checkNotNull(
                businessName, r'SellerRegistration', 'businessName'),
            category: category.build(),
            sellerType: BuiltValueNullFieldError.checkNotNull(
                sellerType, r'SellerRegistration', 'sellerType'),
            sellerTypeLabel: BuiltValueNullFieldError.checkNotNull(
                sellerTypeLabel, r'SellerRegistration', 'sellerTypeLabel'),
            stallPhotoUrl: BuiltValueNullFieldError.checkNotNull(
                stallPhotoUrl, r'SellerRegistration', 'stallPhotoUrl'),
            hasKtpPhoto: BuiltValueNullFieldError.checkNotNull(
                hasKtpPhoto, r'SellerRegistration', 'hasKtpPhoto'),
            registrationChannel: BuiltValueNullFieldError.checkNotNull(
                registrationChannel,
                r'SellerRegistration',
                'registrationChannel'),
            verificationStatus: BuiltValueNullFieldError.checkNotNull(
                verificationStatus,
                r'SellerRegistration',
                'verificationStatus'),
            verificationLabel: BuiltValueNullFieldError.checkNotNull(
                verificationLabel, r'SellerRegistration', 'verificationLabel'),
            statusReason: _statusReason?.build(),
            submittedAt: submittedAt,
            timezone: BuiltValueNullFieldError.checkNotNull(
                timezone, r'SellerRegistration', 'timezone'),
            timezoneLabel: BuiltValueNullFieldError.checkNotNull(
                timezoneLabel, r'SellerRegistration', 'timezoneLabel'),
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
            r'SellerRegistration', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

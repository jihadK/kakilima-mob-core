// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_settings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerSettings extends SellerSettings {
  @override
  final String businessName;
  @override
  final CategoryRef category;
  @override
  final SellerType sellerType;
  @override
  final String sellerTypeLabel;
  @override
  final bool updatedByAdmin;
  @override
  final TimezoneId timezone;
  @override
  final TimezoneLabel timezoneLabel;
  @override
  final bool deliveryEnabled;
  @override
  final int deliveryFee;
  @override
  final num? deliveryRadiusKm;
  @override
  final num deliveryRadiusDefaultKm;
  @override
  final bool showContact;
  @override
  final String? stallPhotoUrl;

  factory _$SellerSettings([void Function(SellerSettingsBuilder)? updates]) =>
      (SellerSettingsBuilder()..update(updates))._build();

  _$SellerSettings._(
      {required this.businessName,
      required this.category,
      required this.sellerType,
      required this.sellerTypeLabel,
      required this.updatedByAdmin,
      required this.timezone,
      required this.timezoneLabel,
      required this.deliveryEnabled,
      required this.deliveryFee,
      this.deliveryRadiusKm,
      required this.deliveryRadiusDefaultKm,
      required this.showContact,
      this.stallPhotoUrl})
      : super._();
  @override
  SellerSettings rebuild(void Function(SellerSettingsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerSettingsBuilder toBuilder() => SellerSettingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerSettings &&
        businessName == other.businessName &&
        category == other.category &&
        sellerType == other.sellerType &&
        sellerTypeLabel == other.sellerTypeLabel &&
        updatedByAdmin == other.updatedByAdmin &&
        timezone == other.timezone &&
        timezoneLabel == other.timezoneLabel &&
        deliveryEnabled == other.deliveryEnabled &&
        deliveryFee == other.deliveryFee &&
        deliveryRadiusKm == other.deliveryRadiusKm &&
        deliveryRadiusDefaultKm == other.deliveryRadiusDefaultKm &&
        showContact == other.showContact &&
        stallPhotoUrl == other.stallPhotoUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, businessName.hashCode);
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, sellerType.hashCode);
    _$hash = $jc(_$hash, sellerTypeLabel.hashCode);
    _$hash = $jc(_$hash, updatedByAdmin.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, timezoneLabel.hashCode);
    _$hash = $jc(_$hash, deliveryEnabled.hashCode);
    _$hash = $jc(_$hash, deliveryFee.hashCode);
    _$hash = $jc(_$hash, deliveryRadiusKm.hashCode);
    _$hash = $jc(_$hash, deliveryRadiusDefaultKm.hashCode);
    _$hash = $jc(_$hash, showContact.hashCode);
    _$hash = $jc(_$hash, stallPhotoUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerSettings')
          ..add('businessName', businessName)
          ..add('category', category)
          ..add('sellerType', sellerType)
          ..add('sellerTypeLabel', sellerTypeLabel)
          ..add('updatedByAdmin', updatedByAdmin)
          ..add('timezone', timezone)
          ..add('timezoneLabel', timezoneLabel)
          ..add('deliveryEnabled', deliveryEnabled)
          ..add('deliveryFee', deliveryFee)
          ..add('deliveryRadiusKm', deliveryRadiusKm)
          ..add('deliveryRadiusDefaultKm', deliveryRadiusDefaultKm)
          ..add('showContact', showContact)
          ..add('stallPhotoUrl', stallPhotoUrl))
        .toString();
  }
}

class SellerSettingsBuilder
    implements Builder<SellerSettings, SellerSettingsBuilder> {
  _$SellerSettings? _$v;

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

  bool? _updatedByAdmin;
  bool? get updatedByAdmin => _$this._updatedByAdmin;
  set updatedByAdmin(bool? updatedByAdmin) =>
      _$this._updatedByAdmin = updatedByAdmin;

  TimezoneId? _timezone;
  TimezoneId? get timezone => _$this._timezone;
  set timezone(TimezoneId? timezone) => _$this._timezone = timezone;

  TimezoneLabel? _timezoneLabel;
  TimezoneLabel? get timezoneLabel => _$this._timezoneLabel;
  set timezoneLabel(TimezoneLabel? timezoneLabel) =>
      _$this._timezoneLabel = timezoneLabel;

  bool? _deliveryEnabled;
  bool? get deliveryEnabled => _$this._deliveryEnabled;
  set deliveryEnabled(bool? deliveryEnabled) =>
      _$this._deliveryEnabled = deliveryEnabled;

  int? _deliveryFee;
  int? get deliveryFee => _$this._deliveryFee;
  set deliveryFee(int? deliveryFee) => _$this._deliveryFee = deliveryFee;

  num? _deliveryRadiusKm;
  num? get deliveryRadiusKm => _$this._deliveryRadiusKm;
  set deliveryRadiusKm(num? deliveryRadiusKm) =>
      _$this._deliveryRadiusKm = deliveryRadiusKm;

  num? _deliveryRadiusDefaultKm;
  num? get deliveryRadiusDefaultKm => _$this._deliveryRadiusDefaultKm;
  set deliveryRadiusDefaultKm(num? deliveryRadiusDefaultKm) =>
      _$this._deliveryRadiusDefaultKm = deliveryRadiusDefaultKm;

  bool? _showContact;
  bool? get showContact => _$this._showContact;
  set showContact(bool? showContact) => _$this._showContact = showContact;

  String? _stallPhotoUrl;
  String? get stallPhotoUrl => _$this._stallPhotoUrl;
  set stallPhotoUrl(String? stallPhotoUrl) =>
      _$this._stallPhotoUrl = stallPhotoUrl;

  SellerSettingsBuilder() {
    SellerSettings._defaults(this);
  }

  SellerSettingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _businessName = $v.businessName;
      _category = $v.category.toBuilder();
      _sellerType = $v.sellerType;
      _sellerTypeLabel = $v.sellerTypeLabel;
      _updatedByAdmin = $v.updatedByAdmin;
      _timezone = $v.timezone;
      _timezoneLabel = $v.timezoneLabel;
      _deliveryEnabled = $v.deliveryEnabled;
      _deliveryFee = $v.deliveryFee;
      _deliveryRadiusKm = $v.deliveryRadiusKm;
      _deliveryRadiusDefaultKm = $v.deliveryRadiusDefaultKm;
      _showContact = $v.showContact;
      _stallPhotoUrl = $v.stallPhotoUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerSettings other) {
    _$v = other as _$SellerSettings;
  }

  @override
  void update(void Function(SellerSettingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerSettings build() => _build();

  _$SellerSettings _build() {
    _$SellerSettings _$result;
    try {
      _$result = _$v ??
          _$SellerSettings._(
            businessName: BuiltValueNullFieldError.checkNotNull(
                businessName, r'SellerSettings', 'businessName'),
            category: category.build(),
            sellerType: BuiltValueNullFieldError.checkNotNull(
                sellerType, r'SellerSettings', 'sellerType'),
            sellerTypeLabel: BuiltValueNullFieldError.checkNotNull(
                sellerTypeLabel, r'SellerSettings', 'sellerTypeLabel'),
            updatedByAdmin: BuiltValueNullFieldError.checkNotNull(
                updatedByAdmin, r'SellerSettings', 'updatedByAdmin'),
            timezone: BuiltValueNullFieldError.checkNotNull(
                timezone, r'SellerSettings', 'timezone'),
            timezoneLabel: BuiltValueNullFieldError.checkNotNull(
                timezoneLabel, r'SellerSettings', 'timezoneLabel'),
            deliveryEnabled: BuiltValueNullFieldError.checkNotNull(
                deliveryEnabled, r'SellerSettings', 'deliveryEnabled'),
            deliveryFee: BuiltValueNullFieldError.checkNotNull(
                deliveryFee, r'SellerSettings', 'deliveryFee'),
            deliveryRadiusKm: deliveryRadiusKm,
            deliveryRadiusDefaultKm: BuiltValueNullFieldError.checkNotNull(
                deliveryRadiusDefaultKm,
                r'SellerSettings',
                'deliveryRadiusDefaultKm'),
            showContact: BuiltValueNullFieldError.checkNotNull(
                showContact, r'SellerSettings', 'showContact'),
            stallPhotoUrl: stallPhotoUrl,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'category';
        category.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerSettings', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

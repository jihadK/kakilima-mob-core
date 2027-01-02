// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_home.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerHome extends SellerHome {
  @override
  final SellingStatus sellingStatus;
  @override
  final String sellingStatusLabel;
  @override
  final SellingSession? session;
  @override
  final SessionEnded? lastSessionEnd;
  @override
  final HomeDelivery delivery;
  @override
  final bool showContact;
  @override
  final ProductsSummary productsSummary;
  @override
  final int spotsCount;
  @override
  final SellingMode? lastSellingMode;
  @override
  final TimezoneId timezone;
  @override
  final TimezoneLabel timezoneLabel;

  factory _$SellerHome([void Function(SellerHomeBuilder)? updates]) =>
      (SellerHomeBuilder()..update(updates))._build();

  _$SellerHome._(
      {required this.sellingStatus,
      required this.sellingStatusLabel,
      this.session,
      this.lastSessionEnd,
      required this.delivery,
      required this.showContact,
      required this.productsSummary,
      required this.spotsCount,
      this.lastSellingMode,
      required this.timezone,
      required this.timezoneLabel})
      : super._();
  @override
  SellerHome rebuild(void Function(SellerHomeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerHomeBuilder toBuilder() => SellerHomeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerHome &&
        sellingStatus == other.sellingStatus &&
        sellingStatusLabel == other.sellingStatusLabel &&
        session == other.session &&
        lastSessionEnd == other.lastSessionEnd &&
        delivery == other.delivery &&
        showContact == other.showContact &&
        productsSummary == other.productsSummary &&
        spotsCount == other.spotsCount &&
        lastSellingMode == other.lastSellingMode &&
        timezone == other.timezone &&
        timezoneLabel == other.timezoneLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sellingStatus.hashCode);
    _$hash = $jc(_$hash, sellingStatusLabel.hashCode);
    _$hash = $jc(_$hash, session.hashCode);
    _$hash = $jc(_$hash, lastSessionEnd.hashCode);
    _$hash = $jc(_$hash, delivery.hashCode);
    _$hash = $jc(_$hash, showContact.hashCode);
    _$hash = $jc(_$hash, productsSummary.hashCode);
    _$hash = $jc(_$hash, spotsCount.hashCode);
    _$hash = $jc(_$hash, lastSellingMode.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, timezoneLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerHome')
          ..add('sellingStatus', sellingStatus)
          ..add('sellingStatusLabel', sellingStatusLabel)
          ..add('session', session)
          ..add('lastSessionEnd', lastSessionEnd)
          ..add('delivery', delivery)
          ..add('showContact', showContact)
          ..add('productsSummary', productsSummary)
          ..add('spotsCount', spotsCount)
          ..add('lastSellingMode', lastSellingMode)
          ..add('timezone', timezone)
          ..add('timezoneLabel', timezoneLabel))
        .toString();
  }
}

class SellerHomeBuilder implements Builder<SellerHome, SellerHomeBuilder> {
  _$SellerHome? _$v;

  SellingStatus? _sellingStatus;
  SellingStatus? get sellingStatus => _$this._sellingStatus;
  set sellingStatus(SellingStatus? sellingStatus) =>
      _$this._sellingStatus = sellingStatus;

  String? _sellingStatusLabel;
  String? get sellingStatusLabel => _$this._sellingStatusLabel;
  set sellingStatusLabel(String? sellingStatusLabel) =>
      _$this._sellingStatusLabel = sellingStatusLabel;

  SellingSessionBuilder? _session;
  SellingSessionBuilder get session =>
      _$this._session ??= SellingSessionBuilder();
  set session(SellingSessionBuilder? session) => _$this._session = session;

  SessionEndedBuilder? _lastSessionEnd;
  SessionEndedBuilder get lastSessionEnd =>
      _$this._lastSessionEnd ??= SessionEndedBuilder();
  set lastSessionEnd(SessionEndedBuilder? lastSessionEnd) =>
      _$this._lastSessionEnd = lastSessionEnd;

  HomeDeliveryBuilder? _delivery;
  HomeDeliveryBuilder get delivery =>
      _$this._delivery ??= HomeDeliveryBuilder();
  set delivery(HomeDeliveryBuilder? delivery) => _$this._delivery = delivery;

  bool? _showContact;
  bool? get showContact => _$this._showContact;
  set showContact(bool? showContact) => _$this._showContact = showContact;

  ProductsSummaryBuilder? _productsSummary;
  ProductsSummaryBuilder get productsSummary =>
      _$this._productsSummary ??= ProductsSummaryBuilder();
  set productsSummary(ProductsSummaryBuilder? productsSummary) =>
      _$this._productsSummary = productsSummary;

  int? _spotsCount;
  int? get spotsCount => _$this._spotsCount;
  set spotsCount(int? spotsCount) => _$this._spotsCount = spotsCount;

  SellingMode? _lastSellingMode;
  SellingMode? get lastSellingMode => _$this._lastSellingMode;
  set lastSellingMode(SellingMode? lastSellingMode) =>
      _$this._lastSellingMode = lastSellingMode;

  TimezoneId? _timezone;
  TimezoneId? get timezone => _$this._timezone;
  set timezone(TimezoneId? timezone) => _$this._timezone = timezone;

  TimezoneLabel? _timezoneLabel;
  TimezoneLabel? get timezoneLabel => _$this._timezoneLabel;
  set timezoneLabel(TimezoneLabel? timezoneLabel) =>
      _$this._timezoneLabel = timezoneLabel;

  SellerHomeBuilder() {
    SellerHome._defaults(this);
  }

  SellerHomeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sellingStatus = $v.sellingStatus;
      _sellingStatusLabel = $v.sellingStatusLabel;
      _session = $v.session?.toBuilder();
      _lastSessionEnd = $v.lastSessionEnd?.toBuilder();
      _delivery = $v.delivery.toBuilder();
      _showContact = $v.showContact;
      _productsSummary = $v.productsSummary.toBuilder();
      _spotsCount = $v.spotsCount;
      _lastSellingMode = $v.lastSellingMode;
      _timezone = $v.timezone;
      _timezoneLabel = $v.timezoneLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerHome other) {
    _$v = other as _$SellerHome;
  }

  @override
  void update(void Function(SellerHomeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerHome build() => _build();

  _$SellerHome _build() {
    _$SellerHome _$result;
    try {
      _$result = _$v ??
          _$SellerHome._(
            sellingStatus: BuiltValueNullFieldError.checkNotNull(
                sellingStatus, r'SellerHome', 'sellingStatus'),
            sellingStatusLabel: BuiltValueNullFieldError.checkNotNull(
                sellingStatusLabel, r'SellerHome', 'sellingStatusLabel'),
            session: _session?.build(),
            lastSessionEnd: _lastSessionEnd?.build(),
            delivery: delivery.build(),
            showContact: BuiltValueNullFieldError.checkNotNull(
                showContact, r'SellerHome', 'showContact'),
            productsSummary: productsSummary.build(),
            spotsCount: BuiltValueNullFieldError.checkNotNull(
                spotsCount, r'SellerHome', 'spotsCount'),
            lastSellingMode: lastSellingMode,
            timezone: BuiltValueNullFieldError.checkNotNull(
                timezone, r'SellerHome', 'timezone'),
            timezoneLabel: BuiltValueNullFieldError.checkNotNull(
                timezoneLabel, r'SellerHome', 'timezoneLabel'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'session';
        _session?.build();
        _$failedField = 'lastSessionEnd';
        _lastSessionEnd?.build();
        _$failedField = 'delivery';
        delivery.build();

        _$failedField = 'productsSummary';
        productsSummary.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerHome', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selling_session.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SellingSessionSellingStatusEnum
    _$sellingSessionSellingStatusEnum_BERJUALAN =
    const SellingSessionSellingStatusEnum._('BERJUALAN');
const SellingSessionSellingStatusEnum
    _$sellingSessionSellingStatusEnum_ISTIRAHAT =
    const SellingSessionSellingStatusEnum._('ISTIRAHAT');
const SellingSessionSellingStatusEnum
    _$sellingSessionSellingStatusEnum_unknownDefaultOpenApi =
    const SellingSessionSellingStatusEnum._('unknownDefaultOpenApi');

SellingSessionSellingStatusEnum _$sellingSessionSellingStatusEnumValueOf(
    String name) {
  switch (name) {
    case 'BERJUALAN':
      return _$sellingSessionSellingStatusEnum_BERJUALAN;
    case 'ISTIRAHAT':
      return _$sellingSessionSellingStatusEnum_ISTIRAHAT;
    case 'unknownDefaultOpenApi':
      return _$sellingSessionSellingStatusEnum_unknownDefaultOpenApi;
    default:
      return _$sellingSessionSellingStatusEnum_unknownDefaultOpenApi;
  }
}

final BuiltSet<SellingSessionSellingStatusEnum>
    _$sellingSessionSellingStatusEnumValues = BuiltSet<
        SellingSessionSellingStatusEnum>(const <SellingSessionSellingStatusEnum>[
  _$sellingSessionSellingStatusEnum_BERJUALAN,
  _$sellingSessionSellingStatusEnum_ISTIRAHAT,
  _$sellingSessionSellingStatusEnum_unknownDefaultOpenApi,
]);

Serializer<SellingSessionSellingStatusEnum>
    _$sellingSessionSellingStatusEnumSerializer =
    _$SellingSessionSellingStatusEnumSerializer();

class _$SellingSessionSellingStatusEnumSerializer
    implements PrimitiveSerializer<SellingSessionSellingStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'BERJUALAN': 'BERJUALAN',
    'ISTIRAHAT': 'ISTIRAHAT',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'BERJUALAN': 'BERJUALAN',
    'ISTIRAHAT': 'ISTIRAHAT',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[SellingSessionSellingStatusEnum];
  @override
  final String wireName = 'SellingSessionSellingStatusEnum';

  @override
  Object serialize(
          Serializers serializers, SellingSessionSellingStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SellingSessionSellingStatusEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SellingSessionSellingStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$SellingSession extends SellingSession {
  @override
  final int id;
  @override
  final DateTime startedAt;
  @override
  final SellingSessionSellingStatusEnum sellingStatus;
  @override
  final String sellingStatusLabel;
  @override
  final SellingMode sellingMode;
  @override
  final String sellingModeLabel;
  @override
  final String statusText;
  @override
  final LatLng position;
  @override
  final DateTime locationAt;
  @override
  final SessionSpot? spot;
  @override
  final int geofenceRadiusM;
  @override
  final bool deliveryAvailableNow;
  @override
  final bool deliveryToggleVisible;
  @override
  final DateTime autoEndAt;
  @override
  final bool visibleToBuyers;
  @override
  final HiddenReason? hiddenReason;
  @override
  final String? hiddenText;
  @override
  final PendingQuestion? pendingQuestion;
  @override
  final bool otherDeviceActive;
  @override
  final TimezoneId timezone;
  @override
  final TimezoneLabel timezoneLabel;

  factory _$SellingSession([void Function(SellingSessionBuilder)? updates]) =>
      (SellingSessionBuilder()..update(updates))._build();

  _$SellingSession._(
      {required this.id,
      required this.startedAt,
      required this.sellingStatus,
      required this.sellingStatusLabel,
      required this.sellingMode,
      required this.sellingModeLabel,
      required this.statusText,
      required this.position,
      required this.locationAt,
      this.spot,
      required this.geofenceRadiusM,
      required this.deliveryAvailableNow,
      required this.deliveryToggleVisible,
      required this.autoEndAt,
      required this.visibleToBuyers,
      this.hiddenReason,
      this.hiddenText,
      this.pendingQuestion,
      required this.otherDeviceActive,
      required this.timezone,
      required this.timezoneLabel})
      : super._();
  @override
  SellingSession rebuild(void Function(SellingSessionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellingSessionBuilder toBuilder() => SellingSessionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellingSession &&
        id == other.id &&
        startedAt == other.startedAt &&
        sellingStatus == other.sellingStatus &&
        sellingStatusLabel == other.sellingStatusLabel &&
        sellingMode == other.sellingMode &&
        sellingModeLabel == other.sellingModeLabel &&
        statusText == other.statusText &&
        position == other.position &&
        locationAt == other.locationAt &&
        spot == other.spot &&
        geofenceRadiusM == other.geofenceRadiusM &&
        deliveryAvailableNow == other.deliveryAvailableNow &&
        deliveryToggleVisible == other.deliveryToggleVisible &&
        autoEndAt == other.autoEndAt &&
        visibleToBuyers == other.visibleToBuyers &&
        hiddenReason == other.hiddenReason &&
        hiddenText == other.hiddenText &&
        pendingQuestion == other.pendingQuestion &&
        otherDeviceActive == other.otherDeviceActive &&
        timezone == other.timezone &&
        timezoneLabel == other.timezoneLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, startedAt.hashCode);
    _$hash = $jc(_$hash, sellingStatus.hashCode);
    _$hash = $jc(_$hash, sellingStatusLabel.hashCode);
    _$hash = $jc(_$hash, sellingMode.hashCode);
    _$hash = $jc(_$hash, sellingModeLabel.hashCode);
    _$hash = $jc(_$hash, statusText.hashCode);
    _$hash = $jc(_$hash, position.hashCode);
    _$hash = $jc(_$hash, locationAt.hashCode);
    _$hash = $jc(_$hash, spot.hashCode);
    _$hash = $jc(_$hash, geofenceRadiusM.hashCode);
    _$hash = $jc(_$hash, deliveryAvailableNow.hashCode);
    _$hash = $jc(_$hash, deliveryToggleVisible.hashCode);
    _$hash = $jc(_$hash, autoEndAt.hashCode);
    _$hash = $jc(_$hash, visibleToBuyers.hashCode);
    _$hash = $jc(_$hash, hiddenReason.hashCode);
    _$hash = $jc(_$hash, hiddenText.hashCode);
    _$hash = $jc(_$hash, pendingQuestion.hashCode);
    _$hash = $jc(_$hash, otherDeviceActive.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, timezoneLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellingSession')
          ..add('id', id)
          ..add('startedAt', startedAt)
          ..add('sellingStatus', sellingStatus)
          ..add('sellingStatusLabel', sellingStatusLabel)
          ..add('sellingMode', sellingMode)
          ..add('sellingModeLabel', sellingModeLabel)
          ..add('statusText', statusText)
          ..add('position', position)
          ..add('locationAt', locationAt)
          ..add('spot', spot)
          ..add('geofenceRadiusM', geofenceRadiusM)
          ..add('deliveryAvailableNow', deliveryAvailableNow)
          ..add('deliveryToggleVisible', deliveryToggleVisible)
          ..add('autoEndAt', autoEndAt)
          ..add('visibleToBuyers', visibleToBuyers)
          ..add('hiddenReason', hiddenReason)
          ..add('hiddenText', hiddenText)
          ..add('pendingQuestion', pendingQuestion)
          ..add('otherDeviceActive', otherDeviceActive)
          ..add('timezone', timezone)
          ..add('timezoneLabel', timezoneLabel))
        .toString();
  }
}

class SellingSessionBuilder
    implements Builder<SellingSession, SellingSessionBuilder> {
  _$SellingSession? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  DateTime? _startedAt;
  DateTime? get startedAt => _$this._startedAt;
  set startedAt(DateTime? startedAt) => _$this._startedAt = startedAt;

  SellingSessionSellingStatusEnum? _sellingStatus;
  SellingSessionSellingStatusEnum? get sellingStatus => _$this._sellingStatus;
  set sellingStatus(SellingSessionSellingStatusEnum? sellingStatus) =>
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

  DateTime? _locationAt;
  DateTime? get locationAt => _$this._locationAt;
  set locationAt(DateTime? locationAt) => _$this._locationAt = locationAt;

  SessionSpotBuilder? _spot;
  SessionSpotBuilder get spot => _$this._spot ??= SessionSpotBuilder();
  set spot(SessionSpotBuilder? spot) => _$this._spot = spot;

  int? _geofenceRadiusM;
  int? get geofenceRadiusM => _$this._geofenceRadiusM;
  set geofenceRadiusM(int? geofenceRadiusM) =>
      _$this._geofenceRadiusM = geofenceRadiusM;

  bool? _deliveryAvailableNow;
  bool? get deliveryAvailableNow => _$this._deliveryAvailableNow;
  set deliveryAvailableNow(bool? deliveryAvailableNow) =>
      _$this._deliveryAvailableNow = deliveryAvailableNow;

  bool? _deliveryToggleVisible;
  bool? get deliveryToggleVisible => _$this._deliveryToggleVisible;
  set deliveryToggleVisible(bool? deliveryToggleVisible) =>
      _$this._deliveryToggleVisible = deliveryToggleVisible;

  DateTime? _autoEndAt;
  DateTime? get autoEndAt => _$this._autoEndAt;
  set autoEndAt(DateTime? autoEndAt) => _$this._autoEndAt = autoEndAt;

  bool? _visibleToBuyers;
  bool? get visibleToBuyers => _$this._visibleToBuyers;
  set visibleToBuyers(bool? visibleToBuyers) =>
      _$this._visibleToBuyers = visibleToBuyers;

  HiddenReason? _hiddenReason;
  HiddenReason? get hiddenReason => _$this._hiddenReason;
  set hiddenReason(HiddenReason? hiddenReason) =>
      _$this._hiddenReason = hiddenReason;

  String? _hiddenText;
  String? get hiddenText => _$this._hiddenText;
  set hiddenText(String? hiddenText) => _$this._hiddenText = hiddenText;

  PendingQuestion? _pendingQuestion;
  PendingQuestion? get pendingQuestion => _$this._pendingQuestion;
  set pendingQuestion(PendingQuestion? pendingQuestion) =>
      _$this._pendingQuestion = pendingQuestion;

  bool? _otherDeviceActive;
  bool? get otherDeviceActive => _$this._otherDeviceActive;
  set otherDeviceActive(bool? otherDeviceActive) =>
      _$this._otherDeviceActive = otherDeviceActive;

  TimezoneId? _timezone;
  TimezoneId? get timezone => _$this._timezone;
  set timezone(TimezoneId? timezone) => _$this._timezone = timezone;

  TimezoneLabel? _timezoneLabel;
  TimezoneLabel? get timezoneLabel => _$this._timezoneLabel;
  set timezoneLabel(TimezoneLabel? timezoneLabel) =>
      _$this._timezoneLabel = timezoneLabel;

  SellingSessionBuilder() {
    SellingSession._defaults(this);
  }

  SellingSessionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _startedAt = $v.startedAt;
      _sellingStatus = $v.sellingStatus;
      _sellingStatusLabel = $v.sellingStatusLabel;
      _sellingMode = $v.sellingMode;
      _sellingModeLabel = $v.sellingModeLabel;
      _statusText = $v.statusText;
      _position = $v.position.toBuilder();
      _locationAt = $v.locationAt;
      _spot = $v.spot?.toBuilder();
      _geofenceRadiusM = $v.geofenceRadiusM;
      _deliveryAvailableNow = $v.deliveryAvailableNow;
      _deliveryToggleVisible = $v.deliveryToggleVisible;
      _autoEndAt = $v.autoEndAt;
      _visibleToBuyers = $v.visibleToBuyers;
      _hiddenReason = $v.hiddenReason;
      _hiddenText = $v.hiddenText;
      _pendingQuestion = $v.pendingQuestion;
      _otherDeviceActive = $v.otherDeviceActive;
      _timezone = $v.timezone;
      _timezoneLabel = $v.timezoneLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellingSession other) {
    _$v = other as _$SellingSession;
  }

  @override
  void update(void Function(SellingSessionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellingSession build() => _build();

  _$SellingSession _build() {
    _$SellingSession _$result;
    try {
      _$result = _$v ??
          _$SellingSession._(
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'SellingSession', 'id'),
            startedAt: BuiltValueNullFieldError.checkNotNull(
                startedAt, r'SellingSession', 'startedAt'),
            sellingStatus: BuiltValueNullFieldError.checkNotNull(
                sellingStatus, r'SellingSession', 'sellingStatus'),
            sellingStatusLabel: BuiltValueNullFieldError.checkNotNull(
                sellingStatusLabel, r'SellingSession', 'sellingStatusLabel'),
            sellingMode: BuiltValueNullFieldError.checkNotNull(
                sellingMode, r'SellingSession', 'sellingMode'),
            sellingModeLabel: BuiltValueNullFieldError.checkNotNull(
                sellingModeLabel, r'SellingSession', 'sellingModeLabel'),
            statusText: BuiltValueNullFieldError.checkNotNull(
                statusText, r'SellingSession', 'statusText'),
            position: position.build(),
            locationAt: BuiltValueNullFieldError.checkNotNull(
                locationAt, r'SellingSession', 'locationAt'),
            spot: _spot?.build(),
            geofenceRadiusM: BuiltValueNullFieldError.checkNotNull(
                geofenceRadiusM, r'SellingSession', 'geofenceRadiusM'),
            deliveryAvailableNow: BuiltValueNullFieldError.checkNotNull(
                deliveryAvailableNow,
                r'SellingSession',
                'deliveryAvailableNow'),
            deliveryToggleVisible: BuiltValueNullFieldError.checkNotNull(
                deliveryToggleVisible,
                r'SellingSession',
                'deliveryToggleVisible'),
            autoEndAt: BuiltValueNullFieldError.checkNotNull(
                autoEndAt, r'SellingSession', 'autoEndAt'),
            visibleToBuyers: BuiltValueNullFieldError.checkNotNull(
                visibleToBuyers, r'SellingSession', 'visibleToBuyers'),
            hiddenReason: hiddenReason,
            hiddenText: hiddenText,
            pendingQuestion: pendingQuestion,
            otherDeviceActive: BuiltValueNullFieldError.checkNotNull(
                otherDeviceActive, r'SellingSession', 'otherDeviceActive'),
            timezone: BuiltValueNullFieldError.checkNotNull(
                timezone, r'SellingSession', 'timezone'),
            timezoneLabel: BuiltValueNullFieldError.checkNotNull(
                timezoneLabel, r'SellingSession', 'timezoneLabel'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'position';
        position.build();

        _$failedField = 'spot';
        _spot?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellingSession', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

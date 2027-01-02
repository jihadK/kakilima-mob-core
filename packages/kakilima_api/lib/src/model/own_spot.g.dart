// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_spot.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OwnSpot extends OwnSpot {
  @override
  final int id;
  @override
  final String name;
  @override
  final String? address;
  @override
  final String? landmark;
  @override
  final DateTime updatedAt;
  @override
  final String? photoUrl;
  @override
  final num lat;
  @override
  final num lng;
  @override
  final String? areaLabel;
  @override
  final bool isPrimary;
  @override
  final bool isCurrent;
  @override
  final DateTime? lastUsedAt;
  @override
  final BuiltList<OwnSpotSchedule> schedules;
  @override
  final String scheduleLabel;
  @override
  final bool updatedByAdmin;

  factory _$OwnSpot([void Function(OwnSpotBuilder)? updates]) =>
      (OwnSpotBuilder()..update(updates))._build();

  _$OwnSpot._(
      {required this.id,
      required this.name,
      this.address,
      this.landmark,
      required this.updatedAt,
      this.photoUrl,
      required this.lat,
      required this.lng,
      this.areaLabel,
      required this.isPrimary,
      required this.isCurrent,
      this.lastUsedAt,
      required this.schedules,
      required this.scheduleLabel,
      required this.updatedByAdmin})
      : super._();
  @override
  OwnSpot rebuild(void Function(OwnSpotBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OwnSpotBuilder toBuilder() => OwnSpotBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OwnSpot &&
        id == other.id &&
        name == other.name &&
        address == other.address &&
        landmark == other.landmark &&
        updatedAt == other.updatedAt &&
        photoUrl == other.photoUrl &&
        lat == other.lat &&
        lng == other.lng &&
        areaLabel == other.areaLabel &&
        isPrimary == other.isPrimary &&
        isCurrent == other.isCurrent &&
        lastUsedAt == other.lastUsedAt &&
        schedules == other.schedules &&
        scheduleLabel == other.scheduleLabel &&
        updatedByAdmin == other.updatedByAdmin;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, landmark.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, photoUrl.hashCode);
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, areaLabel.hashCode);
    _$hash = $jc(_$hash, isPrimary.hashCode);
    _$hash = $jc(_$hash, isCurrent.hashCode);
    _$hash = $jc(_$hash, lastUsedAt.hashCode);
    _$hash = $jc(_$hash, schedules.hashCode);
    _$hash = $jc(_$hash, scheduleLabel.hashCode);
    _$hash = $jc(_$hash, updatedByAdmin.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OwnSpot')
          ..add('id', id)
          ..add('name', name)
          ..add('address', address)
          ..add('landmark', landmark)
          ..add('updatedAt', updatedAt)
          ..add('photoUrl', photoUrl)
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('areaLabel', areaLabel)
          ..add('isPrimary', isPrimary)
          ..add('isCurrent', isCurrent)
          ..add('lastUsedAt', lastUsedAt)
          ..add('schedules', schedules)
          ..add('scheduleLabel', scheduleLabel)
          ..add('updatedByAdmin', updatedByAdmin))
        .toString();
  }
}

class OwnSpotBuilder implements Builder<OwnSpot, OwnSpotBuilder> {
  _$OwnSpot? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _address;
  String? get address => _$this._address;
  set address(String? address) => _$this._address = address;

  String? _landmark;
  String? get landmark => _$this._landmark;
  set landmark(String? landmark) => _$this._landmark = landmark;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  String? _photoUrl;
  String? get photoUrl => _$this._photoUrl;
  set photoUrl(String? photoUrl) => _$this._photoUrl = photoUrl;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  String? _areaLabel;
  String? get areaLabel => _$this._areaLabel;
  set areaLabel(String? areaLabel) => _$this._areaLabel = areaLabel;

  bool? _isPrimary;
  bool? get isPrimary => _$this._isPrimary;
  set isPrimary(bool? isPrimary) => _$this._isPrimary = isPrimary;

  bool? _isCurrent;
  bool? get isCurrent => _$this._isCurrent;
  set isCurrent(bool? isCurrent) => _$this._isCurrent = isCurrent;

  DateTime? _lastUsedAt;
  DateTime? get lastUsedAt => _$this._lastUsedAt;
  set lastUsedAt(DateTime? lastUsedAt) => _$this._lastUsedAt = lastUsedAt;

  ListBuilder<OwnSpotSchedule>? _schedules;
  ListBuilder<OwnSpotSchedule> get schedules =>
      _$this._schedules ??= ListBuilder<OwnSpotSchedule>();
  set schedules(ListBuilder<OwnSpotSchedule>? schedules) =>
      _$this._schedules = schedules;

  String? _scheduleLabel;
  String? get scheduleLabel => _$this._scheduleLabel;
  set scheduleLabel(String? scheduleLabel) =>
      _$this._scheduleLabel = scheduleLabel;

  bool? _updatedByAdmin;
  bool? get updatedByAdmin => _$this._updatedByAdmin;
  set updatedByAdmin(bool? updatedByAdmin) =>
      _$this._updatedByAdmin = updatedByAdmin;

  OwnSpotBuilder() {
    OwnSpot._defaults(this);
  }

  OwnSpotBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _address = $v.address;
      _landmark = $v.landmark;
      _updatedAt = $v.updatedAt;
      _photoUrl = $v.photoUrl;
      _lat = $v.lat;
      _lng = $v.lng;
      _areaLabel = $v.areaLabel;
      _isPrimary = $v.isPrimary;
      _isCurrent = $v.isCurrent;
      _lastUsedAt = $v.lastUsedAt;
      _schedules = $v.schedules.toBuilder();
      _scheduleLabel = $v.scheduleLabel;
      _updatedByAdmin = $v.updatedByAdmin;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OwnSpot other) {
    _$v = other as _$OwnSpot;
  }

  @override
  void update(void Function(OwnSpotBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OwnSpot build() => _build();

  _$OwnSpot _build() {
    _$OwnSpot _$result;
    try {
      _$result = _$v ??
          _$OwnSpot._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'OwnSpot', 'id'),
            name:
                BuiltValueNullFieldError.checkNotNull(name, r'OwnSpot', 'name'),
            address: address,
            landmark: landmark,
            updatedAt: BuiltValueNullFieldError.checkNotNull(
                updatedAt, r'OwnSpot', 'updatedAt'),
            photoUrl: photoUrl,
            lat: BuiltValueNullFieldError.checkNotNull(lat, r'OwnSpot', 'lat'),
            lng: BuiltValueNullFieldError.checkNotNull(lng, r'OwnSpot', 'lng'),
            areaLabel: areaLabel,
            isPrimary: BuiltValueNullFieldError.checkNotNull(
                isPrimary, r'OwnSpot', 'isPrimary'),
            isCurrent: BuiltValueNullFieldError.checkNotNull(
                isCurrent, r'OwnSpot', 'isCurrent'),
            lastUsedAt: lastUsedAt,
            schedules: schedules.build(),
            scheduleLabel: BuiltValueNullFieldError.checkNotNull(
                scheduleLabel, r'OwnSpot', 'scheduleLabel'),
            updatedByAdmin: BuiltValueNullFieldError.checkNotNull(
                updatedByAdmin, r'OwnSpot', 'updatedByAdmin'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'schedules';
        schedules.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'OwnSpot', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_spot.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerSpot extends SellerSpot {
  @override
  final int id;
  @override
  final String name;
  @override
  final String? address;
  @override
  final String? landmark;
  @override
  final String? areaLabel;
  @override
  final String? photoUrl;
  @override
  final num lat;
  @override
  final num lng;
  @override
  final int? distanceM;
  @override
  final bool isCurrent;
  @override
  final BuiltList<SpotSchedule> schedules;
  @override
  final String scheduleLabel;
  @override
  final bool isToday;

  factory _$SellerSpot([void Function(SellerSpotBuilder)? updates]) =>
      (SellerSpotBuilder()..update(updates))._build();

  _$SellerSpot._(
      {required this.id,
      required this.name,
      this.address,
      this.landmark,
      this.areaLabel,
      this.photoUrl,
      required this.lat,
      required this.lng,
      this.distanceM,
      required this.isCurrent,
      required this.schedules,
      required this.scheduleLabel,
      required this.isToday})
      : super._();
  @override
  SellerSpot rebuild(void Function(SellerSpotBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerSpotBuilder toBuilder() => SellerSpotBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerSpot &&
        id == other.id &&
        name == other.name &&
        address == other.address &&
        landmark == other.landmark &&
        areaLabel == other.areaLabel &&
        photoUrl == other.photoUrl &&
        lat == other.lat &&
        lng == other.lng &&
        distanceM == other.distanceM &&
        isCurrent == other.isCurrent &&
        schedules == other.schedules &&
        scheduleLabel == other.scheduleLabel &&
        isToday == other.isToday;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, landmark.hashCode);
    _$hash = $jc(_$hash, areaLabel.hashCode);
    _$hash = $jc(_$hash, photoUrl.hashCode);
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, distanceM.hashCode);
    _$hash = $jc(_$hash, isCurrent.hashCode);
    _$hash = $jc(_$hash, schedules.hashCode);
    _$hash = $jc(_$hash, scheduleLabel.hashCode);
    _$hash = $jc(_$hash, isToday.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerSpot')
          ..add('id', id)
          ..add('name', name)
          ..add('address', address)
          ..add('landmark', landmark)
          ..add('areaLabel', areaLabel)
          ..add('photoUrl', photoUrl)
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('distanceM', distanceM)
          ..add('isCurrent', isCurrent)
          ..add('schedules', schedules)
          ..add('scheduleLabel', scheduleLabel)
          ..add('isToday', isToday))
        .toString();
  }
}

class SellerSpotBuilder implements Builder<SellerSpot, SellerSpotBuilder> {
  _$SellerSpot? _$v;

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

  String? _areaLabel;
  String? get areaLabel => _$this._areaLabel;
  set areaLabel(String? areaLabel) => _$this._areaLabel = areaLabel;

  String? _photoUrl;
  String? get photoUrl => _$this._photoUrl;
  set photoUrl(String? photoUrl) => _$this._photoUrl = photoUrl;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  int? _distanceM;
  int? get distanceM => _$this._distanceM;
  set distanceM(int? distanceM) => _$this._distanceM = distanceM;

  bool? _isCurrent;
  bool? get isCurrent => _$this._isCurrent;
  set isCurrent(bool? isCurrent) => _$this._isCurrent = isCurrent;

  ListBuilder<SpotSchedule>? _schedules;
  ListBuilder<SpotSchedule> get schedules =>
      _$this._schedules ??= ListBuilder<SpotSchedule>();
  set schedules(ListBuilder<SpotSchedule>? schedules) =>
      _$this._schedules = schedules;

  String? _scheduleLabel;
  String? get scheduleLabel => _$this._scheduleLabel;
  set scheduleLabel(String? scheduleLabel) =>
      _$this._scheduleLabel = scheduleLabel;

  bool? _isToday;
  bool? get isToday => _$this._isToday;
  set isToday(bool? isToday) => _$this._isToday = isToday;

  SellerSpotBuilder() {
    SellerSpot._defaults(this);
  }

  SellerSpotBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _address = $v.address;
      _landmark = $v.landmark;
      _areaLabel = $v.areaLabel;
      _photoUrl = $v.photoUrl;
      _lat = $v.lat;
      _lng = $v.lng;
      _distanceM = $v.distanceM;
      _isCurrent = $v.isCurrent;
      _schedules = $v.schedules.toBuilder();
      _scheduleLabel = $v.scheduleLabel;
      _isToday = $v.isToday;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerSpot other) {
    _$v = other as _$SellerSpot;
  }

  @override
  void update(void Function(SellerSpotBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerSpot build() => _build();

  _$SellerSpot _build() {
    _$SellerSpot _$result;
    try {
      _$result = _$v ??
          _$SellerSpot._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'SellerSpot', 'id'),
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'SellerSpot', 'name'),
            address: address,
            landmark: landmark,
            areaLabel: areaLabel,
            photoUrl: photoUrl,
            lat: BuiltValueNullFieldError.checkNotNull(
                lat, r'SellerSpot', 'lat'),
            lng: BuiltValueNullFieldError.checkNotNull(
                lng, r'SellerSpot', 'lng'),
            distanceM: distanceM,
            isCurrent: BuiltValueNullFieldError.checkNotNull(
                isCurrent, r'SellerSpot', 'isCurrent'),
            schedules: schedules.build(),
            scheduleLabel: BuiltValueNullFieldError.checkNotNull(
                scheduleLabel, r'SellerSpot', 'scheduleLabel'),
            isToday: BuiltValueNullFieldError.checkNotNull(
                isToday, r'SellerSpot', 'isToday'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'schedules';
        schedules.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerSpot', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

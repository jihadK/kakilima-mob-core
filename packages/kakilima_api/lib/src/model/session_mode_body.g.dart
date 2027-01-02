// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_mode_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionModeBody extends SessionModeBody {
  @override
  final SellingMode mode;
  @override
  final num lat;
  @override
  final num lng;
  @override
  final int? accuracyM;
  @override
  final int? spotId;
  @override
  final NewSpotInput? newSpot;

  factory _$SessionModeBody([void Function(SessionModeBodyBuilder)? updates]) =>
      (SessionModeBodyBuilder()..update(updates))._build();

  _$SessionModeBody._(
      {required this.mode,
      required this.lat,
      required this.lng,
      this.accuracyM,
      this.spotId,
      this.newSpot})
      : super._();
  @override
  SessionModeBody rebuild(void Function(SessionModeBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionModeBodyBuilder toBuilder() => SessionModeBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionModeBody &&
        mode == other.mode &&
        lat == other.lat &&
        lng == other.lng &&
        accuracyM == other.accuracyM &&
        spotId == other.spotId &&
        newSpot == other.newSpot;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, mode.hashCode);
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, accuracyM.hashCode);
    _$hash = $jc(_$hash, spotId.hashCode);
    _$hash = $jc(_$hash, newSpot.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionModeBody')
          ..add('mode', mode)
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('accuracyM', accuracyM)
          ..add('spotId', spotId)
          ..add('newSpot', newSpot))
        .toString();
  }
}

class SessionModeBodyBuilder
    implements Builder<SessionModeBody, SessionModeBodyBuilder> {
  _$SessionModeBody? _$v;

  SellingMode? _mode;
  SellingMode? get mode => _$this._mode;
  set mode(SellingMode? mode) => _$this._mode = mode;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  int? _accuracyM;
  int? get accuracyM => _$this._accuracyM;
  set accuracyM(int? accuracyM) => _$this._accuracyM = accuracyM;

  int? _spotId;
  int? get spotId => _$this._spotId;
  set spotId(int? spotId) => _$this._spotId = spotId;

  NewSpotInputBuilder? _newSpot;
  NewSpotInputBuilder get newSpot => _$this._newSpot ??= NewSpotInputBuilder();
  set newSpot(NewSpotInputBuilder? newSpot) => _$this._newSpot = newSpot;

  SessionModeBodyBuilder() {
    SessionModeBody._defaults(this);
  }

  SessionModeBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _mode = $v.mode;
      _lat = $v.lat;
      _lng = $v.lng;
      _accuracyM = $v.accuracyM;
      _spotId = $v.spotId;
      _newSpot = $v.newSpot?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionModeBody other) {
    _$v = other as _$SessionModeBody;
  }

  @override
  void update(void Function(SessionModeBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionModeBody build() => _build();

  _$SessionModeBody _build() {
    _$SessionModeBody _$result;
    try {
      _$result = _$v ??
          _$SessionModeBody._(
            mode: BuiltValueNullFieldError.checkNotNull(
                mode, r'SessionModeBody', 'mode'),
            lat: BuiltValueNullFieldError.checkNotNull(
                lat, r'SessionModeBody', 'lat'),
            lng: BuiltValueNullFieldError.checkNotNull(
                lng, r'SessionModeBody', 'lng'),
            accuracyM: accuracyM,
            spotId: spotId,
            newSpot: _newSpot?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'newSpot';
        _newSpot?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SessionModeBody', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

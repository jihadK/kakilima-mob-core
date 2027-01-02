// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_save_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SpotSaveResult extends SpotSaveResult {
  @override
  final OwnSpot spot;
  @override
  final bool reusedExisting;
  @override
  final SpotAutoRemoved? spotAutoRemoved;

  factory _$SpotSaveResult([void Function(SpotSaveResultBuilder)? updates]) =>
      (SpotSaveResultBuilder()..update(updates))._build();

  _$SpotSaveResult._(
      {required this.spot, required this.reusedExisting, this.spotAutoRemoved})
      : super._();
  @override
  SpotSaveResult rebuild(void Function(SpotSaveResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SpotSaveResultBuilder toBuilder() => SpotSaveResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SpotSaveResult &&
        spot == other.spot &&
        reusedExisting == other.reusedExisting &&
        spotAutoRemoved == other.spotAutoRemoved;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, spot.hashCode);
    _$hash = $jc(_$hash, reusedExisting.hashCode);
    _$hash = $jc(_$hash, spotAutoRemoved.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SpotSaveResult')
          ..add('spot', spot)
          ..add('reusedExisting', reusedExisting)
          ..add('spotAutoRemoved', spotAutoRemoved))
        .toString();
  }
}

class SpotSaveResultBuilder
    implements Builder<SpotSaveResult, SpotSaveResultBuilder> {
  _$SpotSaveResult? _$v;

  OwnSpotBuilder? _spot;
  OwnSpotBuilder get spot => _$this._spot ??= OwnSpotBuilder();
  set spot(OwnSpotBuilder? spot) => _$this._spot = spot;

  bool? _reusedExisting;
  bool? get reusedExisting => _$this._reusedExisting;
  set reusedExisting(bool? reusedExisting) =>
      _$this._reusedExisting = reusedExisting;

  SpotAutoRemovedBuilder? _spotAutoRemoved;
  SpotAutoRemovedBuilder get spotAutoRemoved =>
      _$this._spotAutoRemoved ??= SpotAutoRemovedBuilder();
  set spotAutoRemoved(SpotAutoRemovedBuilder? spotAutoRemoved) =>
      _$this._spotAutoRemoved = spotAutoRemoved;

  SpotSaveResultBuilder() {
    SpotSaveResult._defaults(this);
  }

  SpotSaveResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _spot = $v.spot.toBuilder();
      _reusedExisting = $v.reusedExisting;
      _spotAutoRemoved = $v.spotAutoRemoved?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SpotSaveResult other) {
    _$v = other as _$SpotSaveResult;
  }

  @override
  void update(void Function(SpotSaveResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SpotSaveResult build() => _build();

  _$SpotSaveResult _build() {
    _$SpotSaveResult _$result;
    try {
      _$result = _$v ??
          _$SpotSaveResult._(
            spot: spot.build(),
            reusedExisting: BuiltValueNullFieldError.checkNotNull(
                reusedExisting, r'SpotSaveResult', 'reusedExisting'),
            spotAutoRemoved: _spotAutoRemoved?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'spot';
        spot.build();

        _$failedField = 'spotAutoRemoved';
        _spotAutoRemoved?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SpotSaveResult', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

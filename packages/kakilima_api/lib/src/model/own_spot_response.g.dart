// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_spot_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OwnSpotResponse extends OwnSpotResponse {
  @override
  final OwnSpot data;

  factory _$OwnSpotResponse([void Function(OwnSpotResponseBuilder)? updates]) =>
      (OwnSpotResponseBuilder()..update(updates))._build();

  _$OwnSpotResponse._({required this.data}) : super._();
  @override
  OwnSpotResponse rebuild(void Function(OwnSpotResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OwnSpotResponseBuilder toBuilder() => OwnSpotResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OwnSpotResponse && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OwnSpotResponse')..add('data', data))
        .toString();
  }
}

class OwnSpotResponseBuilder
    implements Builder<OwnSpotResponse, OwnSpotResponseBuilder> {
  _$OwnSpotResponse? _$v;

  OwnSpotBuilder? _data;
  OwnSpotBuilder get data => _$this._data ??= OwnSpotBuilder();
  set data(OwnSpotBuilder? data) => _$this._data = data;

  OwnSpotResponseBuilder() {
    OwnSpotResponse._defaults(this);
  }

  OwnSpotResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OwnSpotResponse other) {
    _$v = other as _$OwnSpotResponse;
  }

  @override
  void update(void Function(OwnSpotResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OwnSpotResponse build() => _build();

  _$OwnSpotResponse _build() {
    _$OwnSpotResponse _$result;
    try {
      _$result = _$v ??
          _$OwnSpotResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'OwnSpotResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

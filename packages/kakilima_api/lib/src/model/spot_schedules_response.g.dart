// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_schedules_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SpotSchedulesResponse extends SpotSchedulesResponse {
  @override
  final SpotSchedulesResult data;

  factory _$SpotSchedulesResponse(
          [void Function(SpotSchedulesResponseBuilder)? updates]) =>
      (SpotSchedulesResponseBuilder()..update(updates))._build();

  _$SpotSchedulesResponse._({required this.data}) : super._();
  @override
  SpotSchedulesResponse rebuild(
          void Function(SpotSchedulesResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SpotSchedulesResponseBuilder toBuilder() =>
      SpotSchedulesResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SpotSchedulesResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'SpotSchedulesResponse')
          ..add('data', data))
        .toString();
  }
}

class SpotSchedulesResponseBuilder
    implements Builder<SpotSchedulesResponse, SpotSchedulesResponseBuilder> {
  _$SpotSchedulesResponse? _$v;

  SpotSchedulesResultBuilder? _data;
  SpotSchedulesResultBuilder get data =>
      _$this._data ??= SpotSchedulesResultBuilder();
  set data(SpotSchedulesResultBuilder? data) => _$this._data = data;

  SpotSchedulesResponseBuilder() {
    SpotSchedulesResponse._defaults(this);
  }

  SpotSchedulesResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SpotSchedulesResponse other) {
    _$v = other as _$SpotSchedulesResponse;
  }

  @override
  void update(void Function(SpotSchedulesResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SpotSchedulesResponse build() => _build();

  _$SpotSchedulesResponse _build() {
    _$SpotSchedulesResponse _$result;
    try {
      _$result = _$v ??
          _$SpotSchedulesResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SpotSchedulesResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

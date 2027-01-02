// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_save_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SpotSaveResponse extends SpotSaveResponse {
  @override
  final SpotSaveResult data;

  factory _$SpotSaveResponse(
          [void Function(SpotSaveResponseBuilder)? updates]) =>
      (SpotSaveResponseBuilder()..update(updates))._build();

  _$SpotSaveResponse._({required this.data}) : super._();
  @override
  SpotSaveResponse rebuild(void Function(SpotSaveResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SpotSaveResponseBuilder toBuilder() =>
      SpotSaveResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SpotSaveResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'SpotSaveResponse')..add('data', data))
        .toString();
  }
}

class SpotSaveResponseBuilder
    implements Builder<SpotSaveResponse, SpotSaveResponseBuilder> {
  _$SpotSaveResponse? _$v;

  SpotSaveResultBuilder? _data;
  SpotSaveResultBuilder get data => _$this._data ??= SpotSaveResultBuilder();
  set data(SpotSaveResultBuilder? data) => _$this._data = data;

  SpotSaveResponseBuilder() {
    SpotSaveResponse._defaults(this);
  }

  SpotSaveResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SpotSaveResponse other) {
    _$v = other as _$SpotSaveResponse;
  }

  @override
  void update(void Function(SpotSaveResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SpotSaveResponse build() => _build();

  _$SpotSaveResponse _build() {
    _$SpotSaveResponse _$result;
    try {
      _$result = _$v ??
          _$SpotSaveResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SpotSaveResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_settings_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerSettingsResponse extends SellerSettingsResponse {
  @override
  final SellerSettings data;

  factory _$SellerSettingsResponse(
          [void Function(SellerSettingsResponseBuilder)? updates]) =>
      (SellerSettingsResponseBuilder()..update(updates))._build();

  _$SellerSettingsResponse._({required this.data}) : super._();
  @override
  SellerSettingsResponse rebuild(
          void Function(SellerSettingsResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerSettingsResponseBuilder toBuilder() =>
      SellerSettingsResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerSettingsResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'SellerSettingsResponse')
          ..add('data', data))
        .toString();
  }
}

class SellerSettingsResponseBuilder
    implements Builder<SellerSettingsResponse, SellerSettingsResponseBuilder> {
  _$SellerSettingsResponse? _$v;

  SellerSettingsBuilder? _data;
  SellerSettingsBuilder get data => _$this._data ??= SellerSettingsBuilder();
  set data(SellerSettingsBuilder? data) => _$this._data = data;

  SellerSettingsResponseBuilder() {
    SellerSettingsResponse._defaults(this);
  }

  SellerSettingsResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerSettingsResponse other) {
    _$v = other as _$SellerSettingsResponse;
  }

  @override
  void update(void Function(SellerSettingsResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerSettingsResponse build() => _build();

  _$SellerSettingsResponse _build() {
    _$SellerSettingsResponse _$result;
    try {
      _$result = _$v ??
          _$SellerSettingsResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerSettingsResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

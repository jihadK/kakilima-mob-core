// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_registration_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerRegistrationResponse extends SellerRegistrationResponse {
  @override
  final SellerRegistration data;

  factory _$SellerRegistrationResponse(
          [void Function(SellerRegistrationResponseBuilder)? updates]) =>
      (SellerRegistrationResponseBuilder()..update(updates))._build();

  _$SellerRegistrationResponse._({required this.data}) : super._();
  @override
  SellerRegistrationResponse rebuild(
          void Function(SellerRegistrationResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerRegistrationResponseBuilder toBuilder() =>
      SellerRegistrationResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerRegistrationResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'SellerRegistrationResponse')
          ..add('data', data))
        .toString();
  }
}

class SellerRegistrationResponseBuilder
    implements
        Builder<SellerRegistrationResponse, SellerRegistrationResponseBuilder> {
  _$SellerRegistrationResponse? _$v;

  SellerRegistrationBuilder? _data;
  SellerRegistrationBuilder get data =>
      _$this._data ??= SellerRegistrationBuilder();
  set data(SellerRegistrationBuilder? data) => _$this._data = data;

  SellerRegistrationResponseBuilder() {
    SellerRegistrationResponse._defaults(this);
  }

  SellerRegistrationResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerRegistrationResponse other) {
    _$v = other as _$SellerRegistrationResponse;
  }

  @override
  void update(void Function(SellerRegistrationResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerRegistrationResponse build() => _build();

  _$SellerRegistrationResponse _build() {
    _$SellerRegistrationResponse _$result;
    try {
      _$result = _$v ??
          _$SellerRegistrationResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerRegistrationResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

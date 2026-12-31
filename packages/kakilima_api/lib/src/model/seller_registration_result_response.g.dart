// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_registration_result_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerRegistrationResultResponse
    extends SellerRegistrationResultResponse {
  @override
  final SellerRegistrationResult data;

  factory _$SellerRegistrationResultResponse(
          [void Function(SellerRegistrationResultResponseBuilder)? updates]) =>
      (SellerRegistrationResultResponseBuilder()..update(updates))._build();

  _$SellerRegistrationResultResponse._({required this.data}) : super._();
  @override
  SellerRegistrationResultResponse rebuild(
          void Function(SellerRegistrationResultResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerRegistrationResultResponseBuilder toBuilder() =>
      SellerRegistrationResultResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerRegistrationResultResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'SellerRegistrationResultResponse')
          ..add('data', data))
        .toString();
  }
}

class SellerRegistrationResultResponseBuilder
    implements
        Builder<SellerRegistrationResultResponse,
            SellerRegistrationResultResponseBuilder> {
  _$SellerRegistrationResultResponse? _$v;

  SellerRegistrationResultBuilder? _data;
  SellerRegistrationResultBuilder get data =>
      _$this._data ??= SellerRegistrationResultBuilder();
  set data(SellerRegistrationResultBuilder? data) => _$this._data = data;

  SellerRegistrationResultResponseBuilder() {
    SellerRegistrationResultResponse._defaults(this);
  }

  SellerRegistrationResultResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerRegistrationResultResponse other) {
    _$v = other as _$SellerRegistrationResultResponse;
  }

  @override
  void update(void Function(SellerRegistrationResultResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerRegistrationResultResponse build() => _build();

  _$SellerRegistrationResultResponse _build() {
    _$SellerRegistrationResultResponse _$result;
    try {
      _$result = _$v ??
          _$SellerRegistrationResultResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerRegistrationResultResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

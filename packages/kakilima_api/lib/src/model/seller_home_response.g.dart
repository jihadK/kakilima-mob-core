// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_home_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerHomeResponse extends SellerHomeResponse {
  @override
  final SellerHome data;

  factory _$SellerHomeResponse(
          [void Function(SellerHomeResponseBuilder)? updates]) =>
      (SellerHomeResponseBuilder()..update(updates))._build();

  _$SellerHomeResponse._({required this.data}) : super._();
  @override
  SellerHomeResponse rebuild(
          void Function(SellerHomeResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerHomeResponseBuilder toBuilder() =>
      SellerHomeResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerHomeResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'SellerHomeResponse')
          ..add('data', data))
        .toString();
  }
}

class SellerHomeResponseBuilder
    implements Builder<SellerHomeResponse, SellerHomeResponseBuilder> {
  _$SellerHomeResponse? _$v;

  SellerHomeBuilder? _data;
  SellerHomeBuilder get data => _$this._data ??= SellerHomeBuilder();
  set data(SellerHomeBuilder? data) => _$this._data = data;

  SellerHomeResponseBuilder() {
    SellerHomeResponse._defaults(this);
  }

  SellerHomeResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerHomeResponse other) {
    _$v = other as _$SellerHomeResponse;
  }

  @override
  void update(void Function(SellerHomeResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerHomeResponse build() => _build();

  _$SellerHomeResponse _build() {
    _$SellerHomeResponse _$result;
    try {
      _$result = _$v ??
          _$SellerHomeResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerHomeResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

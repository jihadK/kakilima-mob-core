// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_contact_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerContactResponse extends SellerContactResponse {
  @override
  final SellerContact data;

  factory _$SellerContactResponse(
          [void Function(SellerContactResponseBuilder)? updates]) =>
      (SellerContactResponseBuilder()..update(updates))._build();

  _$SellerContactResponse._({required this.data}) : super._();
  @override
  SellerContactResponse rebuild(
          void Function(SellerContactResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerContactResponseBuilder toBuilder() =>
      SellerContactResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerContactResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'SellerContactResponse')
          ..add('data', data))
        .toString();
  }
}

class SellerContactResponseBuilder
    implements Builder<SellerContactResponse, SellerContactResponseBuilder> {
  _$SellerContactResponse? _$v;

  SellerContactBuilder? _data;
  SellerContactBuilder get data => _$this._data ??= SellerContactBuilder();
  set data(SellerContactBuilder? data) => _$this._data = data;

  SellerContactResponseBuilder() {
    SellerContactResponse._defaults(this);
  }

  SellerContactResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerContactResponse other) {
    _$v = other as _$SellerContactResponse;
  }

  @override
  void update(void Function(SellerContactResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerContactResponse build() => _build();

  _$SellerContactResponse _build() {
    _$SellerContactResponse _$result;
    try {
      _$result = _$v ??
          _$SellerContactResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerContactResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

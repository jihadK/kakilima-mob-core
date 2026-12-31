// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_nearby_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerNearbyResponse extends SellerNearbyResponse {
  @override
  final BuiltList<SellerNearby> data;
  @override
  final SellerNearbyMeta meta;

  factory _$SellerNearbyResponse(
          [void Function(SellerNearbyResponseBuilder)? updates]) =>
      (SellerNearbyResponseBuilder()..update(updates))._build();

  _$SellerNearbyResponse._({required this.data, required this.meta})
      : super._();
  @override
  SellerNearbyResponse rebuild(
          void Function(SellerNearbyResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerNearbyResponseBuilder toBuilder() =>
      SellerNearbyResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerNearbyResponse &&
        data == other.data &&
        meta == other.meta;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerNearbyResponse')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class SellerNearbyResponseBuilder
    implements Builder<SellerNearbyResponse, SellerNearbyResponseBuilder> {
  _$SellerNearbyResponse? _$v;

  ListBuilder<SellerNearby>? _data;
  ListBuilder<SellerNearby> get data =>
      _$this._data ??= ListBuilder<SellerNearby>();
  set data(ListBuilder<SellerNearby>? data) => _$this._data = data;

  SellerNearbyMetaBuilder? _meta;
  SellerNearbyMetaBuilder get meta =>
      _$this._meta ??= SellerNearbyMetaBuilder();
  set meta(SellerNearbyMetaBuilder? meta) => _$this._meta = meta;

  SellerNearbyResponseBuilder() {
    SellerNearbyResponse._defaults(this);
  }

  SellerNearbyResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerNearbyResponse other) {
    _$v = other as _$SellerNearbyResponse;
  }

  @override
  void update(void Function(SellerNearbyResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerNearbyResponse build() => _build();

  _$SellerNearbyResponse _build() {
    _$SellerNearbyResponse _$result;
    try {
      _$result = _$v ??
          _$SellerNearbyResponse._(
            data: data.build(),
            meta: meta.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
        _$failedField = 'meta';
        meta.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SellerNearbyResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

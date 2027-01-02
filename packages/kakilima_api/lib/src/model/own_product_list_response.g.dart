// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_product_list_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OwnProductListResponse extends OwnProductListResponse {
  @override
  final BuiltList<OwnProduct> data;
  @override
  final OwnProductListMeta meta;

  factory _$OwnProductListResponse(
          [void Function(OwnProductListResponseBuilder)? updates]) =>
      (OwnProductListResponseBuilder()..update(updates))._build();

  _$OwnProductListResponse._({required this.data, required this.meta})
      : super._();
  @override
  OwnProductListResponse rebuild(
          void Function(OwnProductListResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OwnProductListResponseBuilder toBuilder() =>
      OwnProductListResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OwnProductListResponse &&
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
    return (newBuiltValueToStringHelper(r'OwnProductListResponse')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class OwnProductListResponseBuilder
    implements Builder<OwnProductListResponse, OwnProductListResponseBuilder> {
  _$OwnProductListResponse? _$v;

  ListBuilder<OwnProduct>? _data;
  ListBuilder<OwnProduct> get data =>
      _$this._data ??= ListBuilder<OwnProduct>();
  set data(ListBuilder<OwnProduct>? data) => _$this._data = data;

  OwnProductListMetaBuilder? _meta;
  OwnProductListMetaBuilder get meta =>
      _$this._meta ??= OwnProductListMetaBuilder();
  set meta(OwnProductListMetaBuilder? meta) => _$this._meta = meta;

  OwnProductListResponseBuilder() {
    OwnProductListResponse._defaults(this);
  }

  OwnProductListResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OwnProductListResponse other) {
    _$v = other as _$OwnProductListResponse;
  }

  @override
  void update(void Function(OwnProductListResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OwnProductListResponse build() => _build();

  _$OwnProductListResponse _build() {
    _$OwnProductListResponse _$result;
    try {
      _$result = _$v ??
          _$OwnProductListResponse._(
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
            r'OwnProductListResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

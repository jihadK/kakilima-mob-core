// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_spot_list_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OwnSpotListResponse extends OwnSpotListResponse {
  @override
  final BuiltList<OwnSpot> data;
  @override
  final OwnSpotListMeta meta;

  factory _$OwnSpotListResponse(
          [void Function(OwnSpotListResponseBuilder)? updates]) =>
      (OwnSpotListResponseBuilder()..update(updates))._build();

  _$OwnSpotListResponse._({required this.data, required this.meta}) : super._();
  @override
  OwnSpotListResponse rebuild(
          void Function(OwnSpotListResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OwnSpotListResponseBuilder toBuilder() =>
      OwnSpotListResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OwnSpotListResponse &&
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
    return (newBuiltValueToStringHelper(r'OwnSpotListResponse')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class OwnSpotListResponseBuilder
    implements Builder<OwnSpotListResponse, OwnSpotListResponseBuilder> {
  _$OwnSpotListResponse? _$v;

  ListBuilder<OwnSpot>? _data;
  ListBuilder<OwnSpot> get data => _$this._data ??= ListBuilder<OwnSpot>();
  set data(ListBuilder<OwnSpot>? data) => _$this._data = data;

  OwnSpotListMetaBuilder? _meta;
  OwnSpotListMetaBuilder get meta => _$this._meta ??= OwnSpotListMetaBuilder();
  set meta(OwnSpotListMetaBuilder? meta) => _$this._meta = meta;

  OwnSpotListResponseBuilder() {
    OwnSpotListResponse._defaults(this);
  }

  OwnSpotListResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OwnSpotListResponse other) {
    _$v = other as _$OwnSpotListResponse;
  }

  @override
  void update(void Function(OwnSpotListResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OwnSpotListResponse build() => _build();

  _$OwnSpotListResponse _build() {
    _$OwnSpotListResponse _$result;
    try {
      _$result = _$v ??
          _$OwnSpotListResponse._(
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
            r'OwnSpotListResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

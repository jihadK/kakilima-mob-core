// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_list_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AreaListResponse extends AreaListResponse {
  @override
  final BuiltList<Area> data;

  factory _$AreaListResponse(
          [void Function(AreaListResponseBuilder)? updates]) =>
      (AreaListResponseBuilder()..update(updates))._build();

  _$AreaListResponse._({required this.data}) : super._();
  @override
  AreaListResponse rebuild(void Function(AreaListResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AreaListResponseBuilder toBuilder() =>
      AreaListResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AreaListResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'AreaListResponse')..add('data', data))
        .toString();
  }
}

class AreaListResponseBuilder
    implements Builder<AreaListResponse, AreaListResponseBuilder> {
  _$AreaListResponse? _$v;

  ListBuilder<Area>? _data;
  ListBuilder<Area> get data => _$this._data ??= ListBuilder<Area>();
  set data(ListBuilder<Area>? data) => _$this._data = data;

  AreaListResponseBuilder() {
    AreaListResponse._defaults(this);
  }

  AreaListResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AreaListResponse other) {
    _$v = other as _$AreaListResponse;
  }

  @override
  void update(void Function(AreaListResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AreaListResponse build() => _build();

  _$AreaListResponse _build() {
    _$AreaListResponse _$result;
    try {
      _$result = _$v ??
          _$AreaListResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AreaListResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

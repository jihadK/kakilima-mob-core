// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_list_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CategoryListResponse extends CategoryListResponse {
  @override
  final BuiltList<Category> data;

  factory _$CategoryListResponse(
          [void Function(CategoryListResponseBuilder)? updates]) =>
      (CategoryListResponseBuilder()..update(updates))._build();

  _$CategoryListResponse._({required this.data}) : super._();
  @override
  CategoryListResponse rebuild(
          void Function(CategoryListResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoryListResponseBuilder toBuilder() =>
      CategoryListResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoryListResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'CategoryListResponse')
          ..add('data', data))
        .toString();
  }
}

class CategoryListResponseBuilder
    implements Builder<CategoryListResponse, CategoryListResponseBuilder> {
  _$CategoryListResponse? _$v;

  ListBuilder<Category>? _data;
  ListBuilder<Category> get data => _$this._data ??= ListBuilder<Category>();
  set data(ListBuilder<Category>? data) => _$this._data = data;

  CategoryListResponseBuilder() {
    CategoryListResponse._defaults(this);
  }

  CategoryListResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoryListResponse other) {
    _$v = other as _$CategoryListResponse;
  }

  @override
  void update(void Function(CategoryListResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoryListResponse build() => _build();

  _$CategoryListResponse _build() {
    _$CategoryListResponse _$result;
    try {
      _$result = _$v ??
          _$CategoryListResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CategoryListResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

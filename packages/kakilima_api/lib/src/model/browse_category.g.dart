// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'browse_category.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BrowseCategory extends BrowseCategory {
  @override
  final int id;
  @override
  final String name;
  @override
  final String iconUrl;

  factory _$BrowseCategory([void Function(BrowseCategoryBuilder)? updates]) =>
      (BrowseCategoryBuilder()..update(updates))._build();

  _$BrowseCategory._(
      {required this.id, required this.name, required this.iconUrl})
      : super._();
  @override
  BrowseCategory rebuild(void Function(BrowseCategoryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BrowseCategoryBuilder toBuilder() => BrowseCategoryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BrowseCategory &&
        id == other.id &&
        name == other.name &&
        iconUrl == other.iconUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, iconUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BrowseCategory')
          ..add('id', id)
          ..add('name', name)
          ..add('iconUrl', iconUrl))
        .toString();
  }
}

class BrowseCategoryBuilder
    implements Builder<BrowseCategory, BrowseCategoryBuilder> {
  _$BrowseCategory? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _iconUrl;
  String? get iconUrl => _$this._iconUrl;
  set iconUrl(String? iconUrl) => _$this._iconUrl = iconUrl;

  BrowseCategoryBuilder() {
    BrowseCategory._defaults(this);
  }

  BrowseCategoryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _iconUrl = $v.iconUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BrowseCategory other) {
    _$v = other as _$BrowseCategory;
  }

  @override
  void update(void Function(BrowseCategoryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BrowseCategory build() => _build();

  _$BrowseCategory _build() {
    final _$result = _$v ??
        _$BrowseCategory._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'BrowseCategory', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'BrowseCategory', 'name'),
          iconUrl: BuiltValueNullFieldError.checkNotNull(
              iconUrl, r'BrowseCategory', 'iconUrl'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

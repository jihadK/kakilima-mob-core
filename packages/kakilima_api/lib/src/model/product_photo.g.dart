// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_photo.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductPhoto extends ProductPhoto {
  @override
  final int id;
  @override
  final String url;
  @override
  final String thumbUrl;

  factory _$ProductPhoto([void Function(ProductPhotoBuilder)? updates]) =>
      (ProductPhotoBuilder()..update(updates))._build();

  _$ProductPhoto._(
      {required this.id, required this.url, required this.thumbUrl})
      : super._();
  @override
  ProductPhoto rebuild(void Function(ProductPhotoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductPhotoBuilder toBuilder() => ProductPhotoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductPhoto &&
        id == other.id &&
        url == other.url &&
        thumbUrl == other.thumbUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jc(_$hash, thumbUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductPhoto')
          ..add('id', id)
          ..add('url', url)
          ..add('thumbUrl', thumbUrl))
        .toString();
  }
}

class ProductPhotoBuilder
    implements Builder<ProductPhoto, ProductPhotoBuilder> {
  _$ProductPhoto? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  String? _thumbUrl;
  String? get thumbUrl => _$this._thumbUrl;
  set thumbUrl(String? thumbUrl) => _$this._thumbUrl = thumbUrl;

  ProductPhotoBuilder() {
    ProductPhoto._defaults(this);
  }

  ProductPhotoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _url = $v.url;
      _thumbUrl = $v.thumbUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductPhoto other) {
    _$v = other as _$ProductPhoto;
  }

  @override
  void update(void Function(ProductPhotoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductPhoto build() => _build();

  _$ProductPhoto _build() {
    final _$result = _$v ??
        _$ProductPhoto._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'ProductPhoto', 'id'),
          url: BuiltValueNullFieldError.checkNotNull(
              url, r'ProductPhoto', 'url'),
          thumbUrl: BuiltValueNullFieldError.checkNotNull(
              thumbUrl, r'ProductPhoto', 'thumbUrl'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

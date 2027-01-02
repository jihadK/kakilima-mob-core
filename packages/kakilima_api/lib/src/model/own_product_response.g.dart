// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_product_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OwnProductResponse extends OwnProductResponse {
  @override
  final OwnProduct data;

  factory _$OwnProductResponse(
          [void Function(OwnProductResponseBuilder)? updates]) =>
      (OwnProductResponseBuilder()..update(updates))._build();

  _$OwnProductResponse._({required this.data}) : super._();
  @override
  OwnProductResponse rebuild(
          void Function(OwnProductResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OwnProductResponseBuilder toBuilder() =>
      OwnProductResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OwnProductResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'OwnProductResponse')
          ..add('data', data))
        .toString();
  }
}

class OwnProductResponseBuilder
    implements Builder<OwnProductResponse, OwnProductResponseBuilder> {
  _$OwnProductResponse? _$v;

  OwnProductBuilder? _data;
  OwnProductBuilder get data => _$this._data ??= OwnProductBuilder();
  set data(OwnProductBuilder? data) => _$this._data = data;

  OwnProductResponseBuilder() {
    OwnProductResponse._defaults(this);
  }

  OwnProductResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OwnProductResponse other) {
    _$v = other as _$OwnProductResponse;
  }

  @override
  void update(void Function(OwnProductResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OwnProductResponse build() => _build();

  _$OwnProductResponse _build() {
    _$OwnProductResponse _$result;
    try {
      _$result = _$v ??
          _$OwnProductResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'OwnProductResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reason_option_list_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReasonOptionListResponse extends ReasonOptionListResponse {
  @override
  final BuiltList<ReasonOption> data;

  factory _$ReasonOptionListResponse(
          [void Function(ReasonOptionListResponseBuilder)? updates]) =>
      (ReasonOptionListResponseBuilder()..update(updates))._build();

  _$ReasonOptionListResponse._({required this.data}) : super._();
  @override
  ReasonOptionListResponse rebuild(
          void Function(ReasonOptionListResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReasonOptionListResponseBuilder toBuilder() =>
      ReasonOptionListResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReasonOptionListResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'ReasonOptionListResponse')
          ..add('data', data))
        .toString();
  }
}

class ReasonOptionListResponseBuilder
    implements
        Builder<ReasonOptionListResponse, ReasonOptionListResponseBuilder> {
  _$ReasonOptionListResponse? _$v;

  ListBuilder<ReasonOption>? _data;
  ListBuilder<ReasonOption> get data =>
      _$this._data ??= ListBuilder<ReasonOption>();
  set data(ListBuilder<ReasonOption>? data) => _$this._data = data;

  ReasonOptionListResponseBuilder() {
    ReasonOptionListResponse._defaults(this);
  }

  ReasonOptionListResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReasonOptionListResponse other) {
    _$v = other as _$ReasonOptionListResponse;
  }

  @override
  void update(void Function(ReasonOptionListResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReasonOptionListResponse build() => _build();

  _$ReasonOptionListResponse _build() {
    _$ReasonOptionListResponse _$result;
    try {
      _$result = _$v ??
          _$ReasonOptionListResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ReasonOptionListResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

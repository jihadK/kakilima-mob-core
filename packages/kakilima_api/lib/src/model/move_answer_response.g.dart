// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'move_answer_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MoveAnswerResponse extends MoveAnswerResponse {
  @override
  final MoveAnswerResult data;

  factory _$MoveAnswerResponse(
          [void Function(MoveAnswerResponseBuilder)? updates]) =>
      (MoveAnswerResponseBuilder()..update(updates))._build();

  _$MoveAnswerResponse._({required this.data}) : super._();
  @override
  MoveAnswerResponse rebuild(
          void Function(MoveAnswerResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MoveAnswerResponseBuilder toBuilder() =>
      MoveAnswerResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MoveAnswerResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'MoveAnswerResponse')
          ..add('data', data))
        .toString();
  }
}

class MoveAnswerResponseBuilder
    implements Builder<MoveAnswerResponse, MoveAnswerResponseBuilder> {
  _$MoveAnswerResponse? _$v;

  MoveAnswerResultBuilder? _data;
  MoveAnswerResultBuilder get data =>
      _$this._data ??= MoveAnswerResultBuilder();
  set data(MoveAnswerResultBuilder? data) => _$this._data = data;

  MoveAnswerResponseBuilder() {
    MoveAnswerResponse._defaults(this);
  }

  MoveAnswerResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MoveAnswerResponse other) {
    _$v = other as _$MoveAnswerResponse;
  }

  @override
  void update(void Function(MoveAnswerResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MoveAnswerResponse build() => _build();

  _$MoveAnswerResponse _build() {
    _$MoveAnswerResponse _$result;
    try {
      _$result = _$v ??
          _$MoveAnswerResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'MoveAnswerResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

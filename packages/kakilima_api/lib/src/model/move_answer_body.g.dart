// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'move_answer_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MoveAnswerBody extends MoveAnswerBody {
  @override
  final MoveAnswer answer;
  @override
  final num? lat;
  @override
  final num? lng;
  @override
  final int? accuracyM;

  factory _$MoveAnswerBody([void Function(MoveAnswerBodyBuilder)? updates]) =>
      (MoveAnswerBodyBuilder()..update(updates))._build();

  _$MoveAnswerBody._({required this.answer, this.lat, this.lng, this.accuracyM})
      : super._();
  @override
  MoveAnswerBody rebuild(void Function(MoveAnswerBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MoveAnswerBodyBuilder toBuilder() => MoveAnswerBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MoveAnswerBody &&
        answer == other.answer &&
        lat == other.lat &&
        lng == other.lng &&
        accuracyM == other.accuracyM;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, answer.hashCode);
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, accuracyM.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MoveAnswerBody')
          ..add('answer', answer)
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('accuracyM', accuracyM))
        .toString();
  }
}

class MoveAnswerBodyBuilder
    implements Builder<MoveAnswerBody, MoveAnswerBodyBuilder> {
  _$MoveAnswerBody? _$v;

  MoveAnswer? _answer;
  MoveAnswer? get answer => _$this._answer;
  set answer(MoveAnswer? answer) => _$this._answer = answer;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  int? _accuracyM;
  int? get accuracyM => _$this._accuracyM;
  set accuracyM(int? accuracyM) => _$this._accuracyM = accuracyM;

  MoveAnswerBodyBuilder() {
    MoveAnswerBody._defaults(this);
  }

  MoveAnswerBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _answer = $v.answer;
      _lat = $v.lat;
      _lng = $v.lng;
      _accuracyM = $v.accuracyM;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MoveAnswerBody other) {
    _$v = other as _$MoveAnswerBody;
  }

  @override
  void update(void Function(MoveAnswerBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MoveAnswerBody build() => _build();

  _$MoveAnswerBody _build() {
    final _$result = _$v ??
        _$MoveAnswerBody._(
          answer: BuiltValueNullFieldError.checkNotNull(
              answer, r'MoveAnswerBody', 'answer'),
          lat: lat,
          lng: lng,
          accuracyM: accuracyM,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

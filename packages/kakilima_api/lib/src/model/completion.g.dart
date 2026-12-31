// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'completion.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Completion extends Completion {
  @override
  final bool isNew;
  @override
  final int? percent;
  @override
  final int? orders;
  @override
  final String label;

  factory _$Completion([void Function(CompletionBuilder)? updates]) =>
      (CompletionBuilder()..update(updates))._build();

  _$Completion._(
      {required this.isNew, this.percent, this.orders, required this.label})
      : super._();
  @override
  Completion rebuild(void Function(CompletionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CompletionBuilder toBuilder() => CompletionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Completion &&
        isNew == other.isNew &&
        percent == other.percent &&
        orders == other.orders &&
        label == other.label;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, isNew.hashCode);
    _$hash = $jc(_$hash, percent.hashCode);
    _$hash = $jc(_$hash, orders.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Completion')
          ..add('isNew', isNew)
          ..add('percent', percent)
          ..add('orders', orders)
          ..add('label', label))
        .toString();
  }
}

class CompletionBuilder implements Builder<Completion, CompletionBuilder> {
  _$Completion? _$v;

  bool? _isNew;
  bool? get isNew => _$this._isNew;
  set isNew(bool? isNew) => _$this._isNew = isNew;

  int? _percent;
  int? get percent => _$this._percent;
  set percent(int? percent) => _$this._percent = percent;

  int? _orders;
  int? get orders => _$this._orders;
  set orders(int? orders) => _$this._orders = orders;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  CompletionBuilder() {
    Completion._defaults(this);
  }

  CompletionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isNew = $v.isNew;
      _percent = $v.percent;
      _orders = $v.orders;
      _label = $v.label;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Completion other) {
    _$v = other as _$Completion;
  }

  @override
  void update(void Function(CompletionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Completion build() => _build();

  _$Completion _build() {
    final _$result = _$v ??
        _$Completion._(
          isNew: BuiltValueNullFieldError.checkNotNull(
              isNew, r'Completion', 'isNew'),
          percent: percent,
          orders: orders,
          label: BuiltValueNullFieldError.checkNotNull(
              label, r'Completion', 'label'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

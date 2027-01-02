import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/kl_tokens.dart';

/// Titik ribuan saat mengetik: "15000" → "15.000". Hanya angka; maks. [maxDigits].
class KlThousandsFormatter extends TextInputFormatter {
  const KlThousandsFormatter({this.maxDigits = 8});

  final int maxDigits;

  static String format(String digits) {
    final buf = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buf.write('.');
      buf.write(digits[i]);
    }
    return buf.toString();
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    digits = digits.replaceFirst(RegExp(r'^0+(?=\d)'), '');
    if (digits.length > maxDigits) return oldValue;
    final text = format(digits);
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// Nilai bilangan bulat dari teks berformat ("15.000" → 15000); kosong → null.
int? klParseMoney(String text) {
  final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
  return digits.isEmpty ? null : int.tryParse(digits);
}

/// Teks awal isian dari nilai (15000 → "15.000").
String klMoneyText(int? value) =>
    value == null ? '' : KlThousandsFormatter.format(value.toString());

/// Isian Rupiah (DESIGN_SYSTEM v2.4 §6.1): 64 dp, awalan "Rp" tetap 20 tebal
/// abu, angka 20 tebal, titik ribuan otomatis, keyboard angka. Nilai = `int`.
class KlMoneyField extends StatelessWidget {
  const KlMoneyField({
    super.key,
    required this.controller,
    this.label,
    this.hint,
    this.errorText,
    this.helperText,
    this.enabled = true,
    this.focusNode,
    this.onChanged,
    this.fieldKey,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final String? label;
  final String? hint;
  final String? errorText;
  final String? helperText;
  final bool enabled;
  final FocusNode? focusNode;
  final ValueChanged<int?>? onChanged;
  final Key? fieldKey;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final big = theme.textTheme.titleLarge?.copyWith(
      fontWeight: FontWeight.w800,
    );
    return TextField(
      key: fieldKey,
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      autofocus: autofocus,
      keyboardType: TextInputType.number,
      inputFormatters: const [KlThousandsFormatter()],
      style: big,
      onChanged: onChanged == null ? null : (t) => onChanged!(klParseMoney(t)),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: errorText,
        errorMaxLines: 3,
        helperText: helperText,
        helperMaxLines: 3,
        constraints: const BoxConstraints(minHeight: KlTapSize.buttonLarge),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 16, right: 6),
          child: Text(
            'Rp',
            style: big?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 18,
        ),
      ),
    );
  }
}

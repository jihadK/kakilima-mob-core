import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../theme/kl_theme_extensions.dart';
import '../theme/kl_tokens.dart';
import '../util/phone.dart';
import '../widgets/kl_banner.dart';
import '../widgets/kl_big_button.dart';

/// H03 Kode OTP (P+D): 6 kotak, isi otomatis (autofill one-time-code),
/// hitung mundur kirim ulang, "Ganti nomor", "Kirim lewat SMS".
///
/// Begitu 6 angka lengkap, [onCompleted] dipanggil (tanpa tombol). Pesan
/// error dari server ditampilkan lewat [errorText] / [notice].
class KlOtpScreen extends StatefulWidget {
  const KlOtpScreen({
    super.key,
    required this.phone,
    required this.onCompleted,
    required this.onChangeNumber,
    this.onResend,
    this.onSendSms,
    this.resendSeconds = 60,
    this.codeLength = 6,
    this.notice,
  });

  final KlPhone phone;
  final ValueChanged<String> onCompleted;
  final VoidCallback onChangeNumber;
  final VoidCallback? onResend;
  final VoidCallback? onSendSms;

  /// `resend_in` dari E01.
  final int resendSeconds;

  /// `code_length` dari E01.
  final int codeLength;

  /// Spanduk info di bawah kotak (mis. "Masuk belum tersambung").
  final String? notice;

  @override
  State<KlOtpScreen> createState() => _KlOtpScreenState();
}

class _KlOtpScreenState extends State<KlOtpScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  Timer? _timer;
  late int _remaining;

  @override
  void initState() {
    super.initState();
    _startCountdown();
    _controller.addListener(_onChanged);
  }

  void _startCountdown() {
    _timer?.cancel();
    _remaining = widget.resendSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() => _remaining = (_remaining - 1).clamp(0, 1 << 30));
      if (_remaining == 0) t.cancel();
    });
  }

  void _onChanged() {
    setState(() {});
    if (_controller.text.length == widget.codeLength) {
      widget.onCompleted(_controller.text);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final pad = KlMetrics.of(context).screenPadding;
    final code = _controller.text;
    final canResend = _remaining == 0;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.back,
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: widget.onChangeNumber,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(pad, 0, pad, KlSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.otpTitle,
                      style: theme.textTheme.headlineMedium,
                    ),
                  ),
                  const SizedBox(height: KlSpacing.sm),
                  Text(
                    l10n.otpLead(widget.phone.localDisplay),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  TextButton(
                    onPressed: widget.onChangeNumber,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      foregroundColor: scheme.primary,
                    ),
                    child: Text(
                      l10n.otpChangeNumber,
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: KlSpacing.lg),
                  _OtpBoxes(
                    controller: _controller,
                    focusNode: _focus,
                    length: widget.codeLength,
                    code: code,
                    labelFor: l10n.otpDigitLabel,
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.check_circle_outline_rounded,
                        size: 20,
                        color: scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          l10n.otpAutofillHint,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (widget.notice != null) ...[
                    const SizedBox(height: KlSpacing.lg),
                    KlBanner(
                      tone: KlBannerTone.info,
                      icon: Icons.info_outline_rounded,
                      body: widget.notice!,
                    ),
                  ],
                  const SizedBox(height: 18),
                  Center(
                    child: canResend
                        ? TextButton(
                            onPressed: () {
                              widget.onResend?.call();
                              _startCountdown();
                              setState(() {});
                            },
                            child: Text(l10n.otpResend),
                          )
                        : Text(
                            l10n.otpResendIn(_remaining),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(pad, 12, pad, 20),
              child: KlBigButton(
                label: l10n.otpSendSms,
                icon: Icons.sms_outlined,
                tone: KlButtonTone.outline,
                onPressed: canResend ? widget.onSendSms : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OtpBoxes extends StatelessWidget {
  const _OtpBoxes({
    required this.controller,
    required this.focusNode,
    required this.length,
    required this.code,
    required this.labelFor,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final int length;
  final String code;
  final String Function(int index) labelFor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Stack(
      children: [
        // Isian sebenarnya (tak terlihat) agar autofill kode & keyboard angka berjalan.
        Positioned.fill(
          child: Opacity(
            opacity: 0,
            child: TextField(
              key: const Key('kl-otp-field'),
              controller: controller,
              focusNode: focusNode,
              autofocus: true,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(length),
              ],
              showCursor: false,
              enableInteractiveSelection: false,
            ),
          ),
        ),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: focusNode.requestFocus,
          child: Row(
            children: [
              for (var i = 0; i < length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: Semantics(
                    label: labelFor(i + 1),
                    value: i < code.length ? code[i] : '',
                    child: Container(
                      height: 68,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(KlRadius.md),
                        border: Border.all(
                          width: 2,
                          color: i == code.length
                              ? scheme.primary
                              : scheme.outline,
                        ),
                        boxShadow: i == code.length
                            ? [
                                BoxShadow(
                                  color: scheme.primaryContainer,
                                  spreadRadius: 3,
                                ),
                              ]
                            : null,
                      ),
                      child: Text(
                        i < code.length ? code[i] : '',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: 30,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

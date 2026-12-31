import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../theme/kl_theme_extensions.dart';
import '../theme/kl_tokens.dart';
import '../util/phone.dart';
import '../widgets/kl_banner.dart';
import '../widgets/kl_big_button.dart';
import '../widgets/kl_brand.dart';
import '../widgets/kl_hero.dart';

/// H02 Masuk (P+D): **1 isian** nomor HP + tombol besar "Kirim Kode".
///
/// Nomor dicek di HP dengan aturan yang sama dengan server (AT-02, D-09:
/// seluler Indonesia, 9–12 digit setelah +62) sebelum [onSubmit] dipanggil.
/// [onSubmit] boleh melempar teks pesan (mis. dari E01) lewat [KlPhoneSubmitError].
class KlPhoneLoginScreen extends StatefulWidget {
  const KlPhoneLoginScreen({
    super.key,
    required this.title,
    required this.lead,
    required this.brandSubtitle,
    required this.onSubmit,
    this.merchant = false,
    this.showBack = false,
  });

  final String title;
  final String lead;
  final String brandSubtitle;
  final Future<void> Function(KlPhone phone) onSubmit;
  final bool merchant;

  /// App Pembeli: H02 dibuka dari gerbang, ada tombol kembali ke layar semula.
  final bool showBack;

  @override
  State<KlPhoneLoginScreen> createState() => _KlPhoneLoginScreenState();
}

/// Kesalahan dari [KlPhoneLoginScreen.onSubmit] untuk ditampilkan di layar.
class KlPhoneSubmitError implements Exception {
  const KlPhoneSubmitError(this.message, {this.blocking = false});

  final String message;

  /// True = batas kirim/terkunci: tampil sebagai spanduk kuning, bukan di bawah isian.
  final bool blocking;
}

class _KlPhoneLoginScreenState extends State<KlPhoneLoginScreen> {
  final _controller = TextEditingController();
  String? _fieldError;
  String? _blockingError;
  bool _sending = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = KlLocalizations.of(context);
    final phone = KlPhone.tryParse(_controller.text);
    if (phone == null) {
      setState(() {
        _fieldError = l10n.phoneInvalid;
        _blockingError = null;
      });
      return;
    }
    setState(() {
      _fieldError = null;
      _blockingError = null;
      _sending = true;
    });
    try {
      await widget.onSubmit(phone);
    } on KlPhoneSubmitError catch (e) {
      if (!mounted) return;
      setState(() {
        if (e.blocking) {
          _blockingError = e.message;
        } else {
          _fieldError = e.message;
        }
      });
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final pad = KlMetrics.of(context).screenPadding;

    final linkStyle = TextStyle(
      color: scheme.primary,
      fontWeight: FontWeight.w700,
    );

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KlHeroBackground(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  pad,
                  widget.showBack ? 4 : 24,
                  pad,
                  4,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        if (widget.showBack) ...[
                          IconButton(
                            tooltip: l10n.back,
                            onPressed: () => Navigator.of(context).maybePop(),
                            icon: const Icon(Icons.arrow_back_rounded),
                          ),
                          const SizedBox(width: 4),
                        ],
                        KlBrandRow(
                          subtitle: widget.brandSubtitle,
                          merchant: widget.merchant,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Center(child: KlCartIllustration(width: 250)),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                pad,
                KlSpacing.xl,
                pad,
                KlSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      widget.title,
                      style: theme.textTheme.headlineMedium,
                    ),
                  ),
                  const SizedBox(height: KlSpacing.sm),
                  Text(
                    widget.lead,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: KlSpacing.xxl),
                  Text(l10n.phoneLabel, style: theme.textTheme.titleSmall),
                  const SizedBox(height: KlSpacing.sm),
                  TextField(
                    key: const Key('kl-phone-field'),
                    controller: _controller,
                    enabled: !_sending,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.done,
                    autofillHints: const [AutofillHints.telephoneNumber],
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'[0-9 +\-.()]'),
                      ),
                      LengthLimitingTextInputFormatter(20),
                    ],
                    style: theme.textTheme.titleMedium,
                    onSubmitted: (_) => _submit(),
                    onChanged: (_) {
                      if (_fieldError != null) {
                        setState(() => _fieldError = null);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: l10n.phoneHint,
                      prefixIcon: const Icon(Icons.smartphone_rounded),
                      errorText: _fieldError,
                      errorMaxLines: 3,
                    ),
                  ),
                  if (_blockingError != null) ...[
                    const SizedBox(height: KlSpacing.md),
                    KlBanner(
                      tone: KlBannerTone.warn,
                      icon: Icons.schedule_rounded,
                      body: _blockingError!,
                    ),
                  ],
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(pad, 12, pad, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  KlBigButton(
                    label: _sending ? l10n.sendingCode : l10n.sendCode,
                    loading: _sending,
                    onPressed: _blockingError != null ? null : _submit,
                  ),
                  const SizedBox(height: 10),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: l10n.termsPrefix),
                        TextSpan(text: l10n.termsLink, style: linkStyle),
                        TextSpan(text: l10n.termsAnd),
                        TextSpan(text: l10n.privacyLink, style: linkStyle),
                        const TextSpan(text: '.'),
                      ],
                    ),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

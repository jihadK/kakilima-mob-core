import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../error/kl_api_exception.dart';
import '../startup/kl_startup.dart';
import '../theme/kl_tokens.dart';
import '../widgets/kl_banner.dart';
import '../widgets/kl_big_button.dart';
import '../widgets/kl_brand.dart';
import '../widgets/kl_hero.dart';

/// H01 Pembuka (P+D): logo, cek E10 & versi. Memanggil [onResult] sekali
/// setelah pemeriksaan selesai; gagal tanpa salinan konfigurasi menampilkan
/// keadaan offline / error dengan tombol Coba Lagi.
class KlSplashScreen extends ConsumerStatefulWidget {
  const KlSplashScreen({
    super.key,
    required this.onResult,
    this.merchant = false,
    this.tagline,
    this.badge,
  });

  final void Function(BuildContext context, KlStartupResult result) onResult;
  final bool merchant;

  /// Teks di bawah nama (app Pembeli: "Jajanan keliling, dekat Anda").
  final String? tagline;

  /// Pil di bawah nama (app Pedagang: "Pedagang").
  final String? badge;

  @override
  ConsumerState<KlSplashScreen> createState() => _KlSplashScreenState();
}

class _KlSplashScreenState extends ConsumerState<KlSplashScreen> {
  bool _done = false;

  @override
  void initState() {
    super.initState();
    ref.listenManual<AsyncValue<KlStartupResult>>(klStartupProvider, (_, next) {
      final result = next.value;
      if (result == null || next.isLoading || _done) return;
      _done = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onResult(context, result);
      });
    }, fireImmediately: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final startup = ref.watch(klStartupProvider);
    final error = startup.hasError && !startup.isLoading
        ? KlApiException.from(startup.error!)
        : null;

    return Scaffold(
      body: KlHeroBackground(
        child: SizedBox.expand(
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, c) => SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: c.maxHeight),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: KlSpacing.xxl),
                      KlAppLogo(merchant: widget.merchant, big: true),
                      const SizedBox(height: KlSpacing.xl),
                      Semantics(
                        header: true,
                        child: Text(
                          'KAKI LIMA',
                          style: theme.textTheme.displayLarge?.copyWith(
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      if (widget.badge != null) ...[
                        const SizedBox(height: KlSpacing.xs),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.secondary,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            widget.badge!,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                      if (widget.tagline != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          widget.tagline!,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                      const SizedBox(height: 28),
                      const KlCartIllustration(width: 290),
                      const SizedBox(height: KlSpacing.xl),
                      if (error == null)
                        _Preparing(text: l10n.splashPreparing)
                      else
                        _StartupError(
                          error: error,
                          onRetry: () => ref.invalidate(klStartupProvider),
                        ),
                      const SizedBox(height: KlSpacing.xxl),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Preparing extends StatelessWidget {
  const _Preparing({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      liveRegion: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox.square(
            dimension: 22,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _StartupError extends StatelessWidget {
  const _StartupError({required this.error, required this.onRetry});

  final KlApiException error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    final offline = error.isOffline;
    return Column(
      children: [
        KlBanner(
          tone: KlBannerTone.danger,
          icon: offline ? Icons.wifi_off_rounded : Icons.error_outline_rounded,
          title: offline ? l10n.offlineTitle : l10n.errorTitle,
          body: offline ? l10n.offlineBody : error.message,
        ),
        const SizedBox(height: KlSpacing.md),
        KlBigButton(
          label: l10n.retry,
          icon: Icons.refresh_rounded,
          onPressed: onRetry,
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../theme/kl_tokens.dart';
import '../widgets/kl_big_button.dart';
import '../widgets/kl_brand.dart';
import '../widgets/kl_hero.dart';

/// Membuka tautan di luar app. Bisa diganti di test.
typedef KlUrlOpener = Future<bool> Function(Uri uri);

Future<bool> klOpenExternal(Uri uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);

/// H13 Perlu pembaruan (P+D): dari 426 `PERLU_PEMBARUAN` atau versi app di
/// bawah `min_version` E10. Tidak bisa ditutup (tombol Kembali diabaikan).
class KlUpdateRequiredScreen extends StatelessWidget {
  const KlUpdateRequiredScreen({
    super.key,
    required this.storeUrl,
    required this.appName,
    this.openUrl = klOpenExternal,
  });

  /// `app.play_store_url` dari E10, atau tautan cadangan app ini.
  final String storeUrl;
  final String appName;
  final KlUrlOpener openUrl;

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    final theme = Theme.of(context);
    const padding = 20.0;
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const KlHeroBackground(
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.only(top: 60),
                  child: Center(child: KlCartIllustration(width: 300)),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  padding,
                  KlSpacing.xxl,
                  padding,
                  0,
                ),
                child: Column(
                  children: [
                    const KlBigIcon(icon: Icons.download_rounded),
                    const SizedBox(height: KlSpacing.lg),
                    Semantics(
                      header: true,
                      child: Text(
                        l10n.updateTitle,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium,
                      ),
                    ),
                    const SizedBox(height: KlSpacing.sm),
                    Text(
                      l10n.updateBody,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(padding, 12, padding, 26),
                child: KlBigButton(
                  label: l10n.updateButton,
                  icon: Icons.download_rounded,
                  onPressed: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    final uri = Uri.tryParse(storeUrl);
                    var ok = false;
                    if (uri != null) {
                      try {
                        ok = await openUrl(uri);
                      } catch (_) {
                        ok = false;
                      }
                    }
                    if (!ok) {
                      messenger
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: Text(l10n.updateOpenFailed(appName)),
                          ),
                        );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

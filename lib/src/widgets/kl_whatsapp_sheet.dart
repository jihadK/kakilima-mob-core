import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../theme/kl_theme_extensions.dart';
import '../theme/kl_tokens.dart';
import 'kl_sheets.dart';
import 'kl_toast.dart';

/// Tautan WhatsApp dengan pesan terisi. [phone] E.164 (`+62812…`) atau angka.
Uri klWhatsAppUri(String phone, String message) {
  final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
  return Uri.https('wa.me', '/$digits', {'text': message});
}

/// Lembar "WhatsApp Admin" (pola H11 "Butuh bantuan?", SPEC-PLAN-02 Pola
/// bersama): judul, alasan, pratinjau pesan terisi, **Buka WhatsApp**, Batal.
///
/// [adminPhone] dari E10 `app.support_whatsapp` (`kontak.wa_admin`); null →
/// toast "Nomor WhatsApp Admin belum tersedia".
Future<void> showKlWhatsAppSheet(
  BuildContext context, {
  required String title,
  required String message,
  required Future<bool> Function(Uri uri) openUrl,
  String? adminPhone,
  String? lead,
}) {
  return showKlSheet<void>(
    context,
    builder: (ctx) => KlWhatsAppSheet(
      title: title,
      lead: lead,
      message: message,
      onOpen: () async {
        final l10n = KlLocalizations.of(ctx);
        final phone = adminPhone;
        final nav = Navigator.of(ctx);
        if (phone == null || phone.isEmpty) {
          nav.pop();
          if (context.mounted) showKlToast(context, l10n.waUnavailable);
          return;
        }
        final ok = await openUrl(klWhatsAppUri(phone, message));
        nav.pop();
        if (!ok && context.mounted) showKlToast(context, l10n.waOpenFailed);
      },
    ),
  );
}

class KlWhatsAppSheet extends StatelessWidget {
  const KlWhatsAppSheet({
    super.key,
    required this.title,
    required this.message,
    required this.onOpen,
    this.lead,
  });

  final String title;
  final String? lead;
  final String message;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title, style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(
          lead ?? l10n.waLead,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: KlColors.of(context).surface2,
            borderRadius: BorderRadius.circular(KlRadius.md),
          ),
          child: Text(message, style: theme.textTheme.bodySmall),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: onOpen,
          icon: const Icon(Icons.chat_outlined),
          label: Text(l10n.waOpen),
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(KlTapSize.buttonLarge),
          ),
        ),
        const SizedBox(height: 4),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}

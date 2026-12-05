import 'package:material_ui/material_ui.dart';
import 'package:vi/core/l10n.dart';

/// A short, in-app summary of the privacy policy. The full policy lives in
/// docs/PRIVACY.md and is linked from the App Store listing.
class PrivacyScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final points = [
      l10n.privacyLocal,
      l10n.privacyNoServers,
      l10n.privacyPhoto,
      l10n.privacyDelete,
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l10n.privacyTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.privacyIntro, style: theme.textTheme.titleMedium),
          const SizedBox(height: 16),
          for (final point in points)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6, right: 10),
                    child: Icon(Icons.circle, size: 6),
                  ),
                  Expanded(
                    child: Text(point, style: theme.textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

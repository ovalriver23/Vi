import 'package:material_ui/material_ui.dart';
import 'package:vi/core/strings.dart';

/// A short, in-app summary of the privacy policy. The full policy lives in
/// docs/PRIVACY.md and is linked from the App Store listing.
class PrivacyScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.privacyTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(AppStrings.privacyIntro, style: theme.textTheme.titleMedium),
          const SizedBox(height: 16),
          for (final point in AppStrings.privacyPoints)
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

import 'package:material_ui/material_ui.dart';
import 'package:vi/core/strings.dart';

class SettingsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settingsTitle)),
      body: const Center(child: Text(AppStrings.settingsComingSoon)),
    );
  }
}

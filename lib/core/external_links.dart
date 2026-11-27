import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> openExternalUrl(BuildContext context, String value) async {
  final uri = Uri.parse(value);
  var launched = false;

  try {
    launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    // Show the same fallback message for platform and browser launch errors.
  }

  if (launched || !context.mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Could not open this link. Please try again.')),
  );
}

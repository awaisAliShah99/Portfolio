import 'package:url_launcher/url_launcher.dart';

Future<void> launchLink(String value) async {
  final uri = Uri.tryParse(value);
  if (uri == null || !uri.hasScheme) return;
  final launched = await launchUrl(
    uri,
    mode: LaunchMode.externalApplication,
  );
  if (!launched) {
    throw StateError('Could not open $value');
  }
}

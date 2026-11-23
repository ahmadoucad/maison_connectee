import 'package:url_launcher/url_launcher.dart';
import 'package:maison_connectee/native/web_search.dart';

class WebSearchUrlLauncherImpl implements WebSearch {
  @override
  Future<void> search(String query) async {
    final uri = Uri.https('www.google.com', '/search', {'q': query});
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
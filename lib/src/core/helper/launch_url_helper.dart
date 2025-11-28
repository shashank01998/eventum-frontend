import 'package:url_launcher/url_launcher.dart';

class LaunchUrlHelper {
  static launch(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }else{
      print(url);
    }
  }
}

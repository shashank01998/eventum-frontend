import 'package:url_launcher/url_launcher.dart';

//http://www.linkedin.com/shareArticle?mini=true&url=https://goeventum.com/&title=test&summary=some%20summary%20if%20you%20want&source=stackoverflow.com
class ShareHelper {
  //http://www.linkedin.com/shareArticle?mini=true&url=https://stackoverflow.com/questions/10713542/how-to-make-custom-linkedin-share-button/10737122&title=How%20to%20make%20custom%20linkedin%20share%20button&summary=some%20summary%20if%20you%20want&source=stackoverflow.com
  //String linkedInShareUrl = 'https://www.linkedin.com/sharing/share-offsite/?url';
  // String linkedInShareUrl =  'https://www.linkedin.com/feed/?shareActive=true&text=';
  String linkedInShareUrl =
      'http://www.linkedin.com/shareArticle?mini=true&url=';
  String twitterShareUrl = 'http://twitter.com/share?url';
  String facebookShareUrl = 'https://www.facebook.com/sharer/sharer.php?u';

  void shareOnLinkedIn() async {
    const String linkedInShareUrl = "https://uxi24.goeventum.com/";
    final String encodedUrl = Uri.encodeFull(linkedInShareUrl);
    final String linkedInUrl = "${this.linkedInShareUrl}=$encodedUrl";
    if (await canLaunchUrl(Uri.parse(linkedInUrl))) {
      await launchUrl(Uri.parse(linkedInUrl));
    } else {}
  }

  void shareOnTwitter() async {
    const String linkedInShareUrl = "https://uxi24.goeventum.com/";
    final String encodedUrl = Uri.encodeFull(linkedInShareUrl);
    final String linkedInUrl = "$twitterShareUrl=$encodedUrl";
    if (await canLaunchUrl(Uri.parse(linkedInUrl))) {
      await launchUrl(Uri.parse(linkedInUrl));
    } else {}
  }

  void shareOnFacebook() async {
    const String linkedInShareUrl = "https://uxi24.goeventum.com/";
    final String encodedUrl = Uri.encodeFull(linkedInShareUrl);
    final String linkedInUrl = "$facebookShareUrl=$encodedUrl&display=page";
    if (await canLaunchUrl(Uri.parse(linkedInUrl))) {
      await launchUrl(Uri.parse(linkedInUrl));
    } else {}
  }
//http://twitter.com/share?text=text goes here&url
//https://www.facebook.com/sharer/sharer.php?u=#url
}

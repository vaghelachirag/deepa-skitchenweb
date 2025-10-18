import 'package:url_launcher/url_launcher.dart';

class Utils {
  static void openWp() async {
    const phone = "+917878934042"; // your WhatsApp number
    final message = Uri.encodeComponent(
      "Hi! I'm interested in your Tiffin service 🍱",
    );
    final whatsappUrl = Uri.parse("https://wa.me/$phone?text=$message");

    if (await canLaunchUrl(whatsappUrl)) {
      await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
    } else {
      throw "Could not launch WhatsApp";
    }
  }
}

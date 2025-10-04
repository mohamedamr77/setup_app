import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherService {
  static Future<void> launchUrlString(
      String urlString, {
        LaunchMode mode = LaunchMode.platformDefault,
      }) async {
    final Uri url = Uri.parse(urlString);
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: mode);
      } else {
        throw 'Could not launch $urlString';
      }
    } catch (e) {
      debugPrint('Error launching URL: $e');
      rethrow;
    }
  }

  /// Open Google Maps with a marker at given latitude and longitude
  static Future<void> openGoogleMaps(double latitude, double longitude) async {
    final String googleMapsUrl =
        'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';

    await launchUrlString(googleMapsUrl, mode: LaunchMode.externalApplication);
  }

  static Future<void> launchWhatsApp({
    required String name,
    required String message,
  }) async {
    final String url = 'https://api.whatsapp.com/send?phone=${01157280800}';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  /// 📞 Make a phone call using the given phone number
  static Future<void> makePhoneCall(String phoneNumber) async {
    final Uri telUri = Uri(scheme: 'tel', path: phoneNumber);

    try {
      if (await canLaunchUrl(telUri)) {
        await launchUrl(telUri);
      } else {
        throw 'Could not launch phone call to $phoneNumber';
      }
    } catch (e) {
      debugPrint('Error making phone call: $e');
      rethrow;
    }
  }
}
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  static Future<void> init() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    await messaging.requestPermission();

    final token = await messaging.getToken(
      vapidKey: 'BIBu-4uiOnN31dHy3BNGgPmatdesViGhHgydUqOSl5HDD2eE8qFmOJQDRuPFQn-QyvHBk_gLpAjxms1jtzSx2wc',
    );

    print('WEB FCM TOKEN: $token');
  }
}

import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:logger/web.dart';
import 'package:movie_app/di.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Handling a background message: ${message.messageId}");
}

class FirebaseServices {
  static final firebaseMessaging = FirebaseMessaging.instance;
  static final Logger logger = getIt.get();

  static Future<void> initNotifications() async {
    // chõ này để kết nối với firebase khi vào app để lấy fcm token
    await firebaseMessaging.requestPermission();
    String? token;
    if (Platform.isIOS) {
      token = await firebaseMessaging.getAPNSToken();
    } else {
      token = await firebaseMessaging.getToken();
    }

    logger.i('Token : $token');
    // hàm này để chạy chế độ nền để nắng nghe thông báo
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.data['type'] == 'watchAMovie' &&
          message.data['slug'] != null) {
        final String slug = message.data['slug'];
        logger.i(slug);

        return;
      }
    });
  }
}

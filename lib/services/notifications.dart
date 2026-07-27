import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:rank_crackers/Screen/Dashboard/home_page/Controller.dart';
import '../Screen/notification/notification_controller.dart';

class NotificationService {
  final FirebaseMessaging messaging = FirebaseMessaging.instance;

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  bool isInitialized = false;

  Future<void> requestPermission() async {
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    debugPrint("Permission: ${settings.authorizationStatus}");
  }

  Future<void> getToken() async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      String? token = await messaging.getToken();
      debugPrint("TOKEN: $token");
    } catch (e) {
      debugPrint("TOKEN ERROR: $e");
    }
  }

  Future<void> initLocalNotification(BuildContext context) async {
    if (isInitialized) return;

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();

    const settings = InitializationSettings(
      android: android,
      iOS: ios,
    );

    await flutterLocalNotificationsPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: (response) {
        final payload = response.payload ?? "";
        final parts = payload.split("|");

        final type = parts[0];
        final url = parts.length > 1 ? parts[1] : "";

        if (response.actionId == 'play_video' || type == "video") {
          // Get.offAll(NotificationListScreen());
        }

        if (response.actionId == 'play_audio' || type == "audio") {
          // Get.offAll(NotificationListScreen());
        }

        if (response.actionId == 'open_image' || type == "image") {
          // Get.to(() => NotificationListScreen());
        }

      },
    );

    isInitialized = true;
  }

  void initFirebase(BuildContext context) {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      Get.find<Dashboard_Controller>().increaseBadge();
      if (Platform.isAndroid) {
        showNotification(message);
      }

      if (Platform.isIOS) {
        iosForeground();
      }
    });
  }


  void iosForeground() async {
    await messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<void> setupInteractMessage(BuildContext context) async {
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      handleMessage(context);
    });

    RemoteMessage? initialMessage =
    await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {
      handleMessage(context);
    }
  }

  void handleMessage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SecondScreen()),
    );
  }

  Future<String> _downloadAndSaveFile(String url, String fileName) async {
    final directory = await Directory.systemTemp.createTemp();
    final filePath = '${directory.path}/$fileName';

    final response = await HttpClient().getUrl(Uri.parse(url));
    final file = File(filePath);
    final bytes = await response.close();
    await bytes.pipe(file.openWrite());

    return filePath;
  }


  Future<void> showNotification(RemoteMessage message) async {
    const channelId = "media_channel";

    final data = message.data;

    final title = message.notification?.title ?? data['title'] ?? "No Title";

    final body = message.notification?.body ?? data['body'] ?? "No Body";

    final imageUrl = data['image'];
    final type = data['type'];
    final mediaUrl = data['mediaUrl'];

    BigPictureStyleInformation? bigPictureStyle;

    if (imageUrl != null && imageUrl.isNotEmpty) {
      final bigPicture = await _downloadAndSaveFile(imageUrl, 'bigPicture');

      bigPictureStyle = BigPictureStyleInformation(
        FilePathAndroidBitmap(bigPicture),
        contentTitle: title,
        summaryText: body,
      );
    }

    final androidDetails = AndroidNotificationDetails(
      channelId,
      "Media Channel",
      importance: Importance.high,
      priority: Priority.high,
      styleInformation: bigPictureStyle,
      actions: <AndroidNotificationAction>[
        if (type == "video")
          const AndroidNotificationAction('play_video', '▶ Play'),
        if (type == "audio")
          const AndroidNotificationAction('play_audio', '🎧 Listen'),
        if (type == "image")
          const AndroidNotificationAction('open_image', '🖼 View'),
      ],
    );

    final details = NotificationDetails(android: androidDetails);

    await Get.put(NotificationController()).addNotification({
      "title": title,
      "body": body,
      "type": type,
      "url": mediaUrl,
      "image": imageUrl,
      "timestamp": DateTime.now().toIso8601String(),
      "isRead": false,
    });

    await flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      details,
      payload: "$type|$mediaUrl",
    );
  }

}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Opened from Notification")),
      body: const Center(child: Text("Success")),
    );
  }
}
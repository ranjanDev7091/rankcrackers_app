import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationController extends GetxController {
  var notifications = [].obs;
  var unreadCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  Future<void> loadNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList("notifications") ?? [];

    notifications.value = list.map((e) => jsonDecode(e)).toList();
    unreadCount.value = notifications.where((e) => e['isRead'] == false).length;
  }

  void markAllAsRead() {
    for (var item in notifications) {
      item['isRead'] = true;
    }

    unreadCount.value = 0;
    saveNotifications();
  }

  void markAsRead(int index) {
    notifications[index]['isRead'] = true;

    unreadCount.value =
        notifications.where((e) => e['isRead'] == false).length;

    saveNotifications();
  }

  Future<void> addNotification(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();

    final list = prefs.getStringList("notifications") ?? [];
    list.insert(0, jsonEncode(data));

    await prefs.setStringList("notifications", list);

    loadNotifications();
  }

  void saveNotifications() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> list =
    notifications.map((e) => jsonEncode(e)).toList();

    await prefs.setStringList("notifications", list);
  }

  void clearBadge() {
    unreadCount.value = 0;
  }
}
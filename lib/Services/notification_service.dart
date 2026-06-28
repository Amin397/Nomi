import 'dart:convert';

import 'package:bestie/Models/Inbox/inbox_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

import '../Consts/colors.dart';

import 'dart:convert';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
  FlutterLocalNotificationsPlugin();

  // -------------------------------
  // INITIALIZATION
  // -------------------------------
  static Future<void> initialize() async {
    // ANDROID
    const AndroidInitializationSettings androidSettings =
    AndroidInitializationSettings('@mipmap/launcher_icon');

    // IOS (Darwin)
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: _handleNotificationTap,
      onDidReceiveBackgroundNotificationResponse: _handleNotificationTap,
    );
  }

  // -------------------------------
  // SHOW NOTIFICATION
  // -------------------------------
  static Future<void> showNotification(RemoteMessage message) async {
    // ANDROID
    final AndroidNotificationDetails androidDetails =
    AndroidNotificationDetails(
      'default_channel',
      'General Notifications',
      importance: Importance.max,
      priority: Priority.high,
      color: accentColor,
      icon: '@mipmap/launcher_icon', // ← فقط Android
    );

    // IOS
    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();

    final NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Payload (تا روی کلیک هم اطلاعات داشته باشی)
    final payload = jsonEncode({
      "title": message.notification?.title,
      "body": message.notification?.body,
      "status": 'goToSingleInbox',
    });

    await _plugin.show(
      id: message.hashCode,
      title: message.notification?.title ?? "No Title",
      body: message.notification?.body ?? "No Body",
      notificationDetails: platformDetails,
      payload: payload,
    );
  }

  // -------------------------------
  // HANDLE TAP ON NOTIFICATION
  // -------------------------------
  static Future<void> _handleNotificationTap(
      NotificationResponse response) async {
    if (response.payload == null) return;

    final Map<String, dynamic> data = jsonDecode(response.payload!);

    if (data['status'] == "goToSingleInbox") {
      print(data['title']);
      print(data['body']);

      final regex = RegExp(r'KN\d{8}');
      final quizToken = regex.stringMatch(data['body'] ?? "");

      if (quizToken == null) {
        showErrorSnackBar(body: 'Token not found');
        return;
      }

      showLoadingAlert();


      ApiResult? result = await InboxService().getAllInbox(page: '1' , perPage: '1000');

      Get.back();
      if (result is ApiResult && result.statusCode == 200) {
        List<InboxModel> inboxList = InboxModel.listFromJson(result.body!['data']);
        await Get.toNamed(
          NameRouts.singleInbox,
          arguments: {'index': 1, 'inbox': inboxList.singleWhere((e)=>e.token == quizToken)},
        );

        closeKeyboard();
      }else {
        showErrorSnackBar(body: 'Session not found');
      }

    }
  }
}

import 'package:flutter/foundation.dart';

Future<void> initNotifications() async {
  // Desktop / web: just print log, no Android code
  debugPrint("Notifications initialized (desktop/web)");
}

Future<void> showNotification(String title, String body) async {
  // Desktop / web: just print to console
  debugPrint("Notification: $title - $body");
}

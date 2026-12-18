import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class DeviceService {
  static final FlutterLocalNotificationsPlugin notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> initializeNotifications() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await notifications.initialize(settings);
  }

  static Future<void> showDemoNotification() async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'foodie_updates',
        'Foodie Updates',
        channelDescription: 'Demo order and app notifications',
        importance: Importance.high,
        priority: Priority.high,
      ),
    );
    await notifications.show(
      1, 'Foodie Mobile', 'Your demo notification is working!', details);
  }

  static Future<Position> getCurrentLocation() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) throw Exception('Enable location services on your device.');
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception('Location permission was not granted.');
    }
    return Geolocator.getCurrentPosition();
  }

  static Future<XFile?> pickImage({required bool camera}) async {
    final status = camera
        ? await Permission.camera.request()
        : await Permission.photos.request();
    if (!status.isGranted && !status.isLimited) {
      throw Exception('Required image permission was not granted.');
    }
    final picker = ImagePicker();
    return picker.pickImage(
      source: camera ? ImageSource.camera : ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1200,
    );
  }
}

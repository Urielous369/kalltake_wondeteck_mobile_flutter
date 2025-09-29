import 'package:permission_handler/permission_handler.dart';

class PermissionManager {
  static Future<bool> askForPermission(Permission permission) async {
    final status = await permission.request();
    return status.isGranted;
  }

  static Future<void> requestMediaPermissions() async {
    await [Permission.camera, Permission.storage, Permission.photos].request();
  }
}
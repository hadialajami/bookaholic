import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_routes.dart';
import '../../core/services/storage_service.dart';
import 'package:flutter/foundation.dart';

class AdminMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
        if (kDebugMode && const bool.fromEnvironment('PREVIEW')) return null;
    final s = Get.find<StorageService>();
    final isOwner = s.hasSession && (s.user?.isOwner ?? false);
    return isOwner ? null : const RouteSettings(name: AppRoutes.adminLogin);
  }
}
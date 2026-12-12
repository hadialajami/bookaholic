import 'package:bookaholic/core/services/api_service.dart';
import 'package:bookaholic/core/services/dio_client.dart';
import 'package:bookaholic/core/services/storage_service.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<StorageService>(StorageService());

    Get.put<DioClient>(
      DioClient().init(),
    );

    Get.put<ApiService>(
      ApiService(),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync(() => StorageService().init(), permanent: true);
  Get.put(ApiService(), permanent: true);
  runApp(const NookApp());
}

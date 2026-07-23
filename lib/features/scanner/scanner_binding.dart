import 'package:get/get.dart';

import 'provider/gemini_provider.dart';
import 'repository/firebase_scanner_repository.dart';
import 'repository/scanner_repository.dart';
import 'viewmodel/scanner_viewmodel.dart';

class ScannerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GeminiProvider>(() => GeminiProvider());
    Get.lazyPut<ScannerRepository>(() => FirebaseScannerRepository());
    Get.lazyPut<ScannerViewmodel>(
      () => ScannerViewmodel(
        geminiProvider: Get.find<GeminiProvider>(),
        scannerRepository: Get.find<ScannerRepository>(),
      ),
    );
  }
}

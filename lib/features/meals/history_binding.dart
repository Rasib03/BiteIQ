import 'package:get/get.dart';
import 'repository/firebase_history_repository.dart';
import 'repository/history_repository.dart';
import 'viewmodel/history_viewmodel.dart';

class HistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HistoryRepository>(() => FirebaseHistoryRepository());
    Get.lazyPut<HistoryViewModel>(
      () => HistoryViewModel(repository: Get.find<HistoryRepository>()),
    );
  }
}

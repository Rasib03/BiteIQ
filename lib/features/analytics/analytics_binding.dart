import 'package:get/get.dart';
import '../home/repository/firebase_home_repository.dart';
import 'viewmodel/analytics_viewmodel.dart';

class AnalyticsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AnalyticsViewModel>(
      () => AnalyticsViewModel(homeRepository: FirebaseHomeRepository()),
    );
  }
}

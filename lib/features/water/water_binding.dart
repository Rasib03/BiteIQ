import 'package:get/get.dart';
import '../home/repository/firebase_home_repository.dart';
import 'viewmodel/water_viewmodel.dart';

class WaterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WaterViewModel>(
      () => WaterViewModel(homeRepository: FirebaseHomeRepository()),
    );
  }
}

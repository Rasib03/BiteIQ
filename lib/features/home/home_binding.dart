import 'package:get/get.dart';
import '../profile/repository/firebase_profile_repository.dart';
import '../profile/repository/profile_repository.dart';
import 'repository/firebase_home_repository.dart';
import 'repository/home_repository.dart';
import 'viewmodel/home_viewmodel.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeRepository>(() => FirebaseHomeRepository());
    Get.lazyPut<ProfileRepository>(() => FirebaseProfileRepository());
    Get.lazyPut<HomeViewModel>(
      () => HomeViewModel(
        homeRepository: Get.find<HomeRepository>(),
        profileRepository: Get.find<ProfileRepository>(),
      ),
    );
  }
}

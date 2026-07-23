import 'package:get/get.dart';
import '../profile/repository/firebase_profile_repository.dart';
import 'viewmodel/goals_viewmodel.dart';

class GoalsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GoalsViewModel>(
      () => GoalsViewModel(profileRepository: FirebaseProfileRepository()),
    );
  }
}

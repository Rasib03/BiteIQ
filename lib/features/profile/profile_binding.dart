import 'package:get/get.dart';
import '../authentication/repository/auth_repository.dart';
import '../authentication/repository/firebase_auth_repository.dart';
import 'repository/firebase_profile_repository.dart';
import 'repository/profile_repository.dart';
import 'viewmodel/edit_profile_viewmodel.dart';
import 'viewmodel/profile_viewmodel.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileRepository>(() => FirebaseProfileRepository());
    Get.lazyPut<AuthRepository>(() => FirebaseAuthRepository());
    Get.lazyPut<ProfileViewModel>(
      () => ProfileViewModel(
        profileRepository: Get.find<ProfileRepository>(),
        authRepository: Get.find<AuthRepository>(),
      ),
    );
    Get.lazyPut<EditProfileViewModel>(
      () => EditProfileViewModel(
        profileRepository: Get.find<ProfileRepository>(),
      ),
    );
  }
}

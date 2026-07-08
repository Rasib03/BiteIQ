import '../../../data/models/user_profile_model.dart';

abstract class ProfileRepository {
  Future<UserProfileModel?> fetchProfile(String uid);
  Future<void> createProfile(UserProfileModel profile);
  Future<void> updateProfile(UserProfileModel profile);
  Stream<UserProfileModel?> profileStream(String uid);
}

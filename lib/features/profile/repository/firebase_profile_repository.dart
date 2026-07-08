import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/user_profile_model.dart';
import 'profile_repository.dart';

class FirebaseProfileRepository implements ProfileRepository {
  final _db = FirebaseFirestore.instance;

  CollectionReference get _users => _db.collection('users');

  @override
  Future<UserProfileModel?> fetchProfile(String uid) async {
    final doc = await _users.doc(uid).get();
    if (!doc.exists) return null;
    return UserProfileModel.fromFirestore(doc);
  }

  @override
  Future<void> createProfile(UserProfileModel profile) async {
    await _users.doc(profile.uid).set(profile.toFirestore());
  }

  @override
  Future<void> updateProfile(UserProfileModel profile) async {
    await _users.doc(profile.uid).update(profile.toFirestore());
  }

  @override
  Stream<UserProfileModel?> profileStream(String uid) {
    return _users.doc(uid).snapshots().map((doc) {
      if (!doc.exists) return null;
      return UserProfileModel.fromFirestore(doc);
    });
  }
}

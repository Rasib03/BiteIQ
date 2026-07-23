import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' show RouteSettings;
import 'package:get/get.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;
  @override
  RouteSettings? redirect(String? route) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const RouteSettings(name: '/signIn');
    }
    return null;
  }
}

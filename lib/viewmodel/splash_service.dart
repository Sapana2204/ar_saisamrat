import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

import '../utils/routes/routes_names.dart';


class SplashService {
  static Future<void> checkAuthentication(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null || JwtDecoder.isExpired(token)) {
      // 👉 User not logged in → go to Login
      Navigator.pushReplacementNamed(context, RouteNames.welcomeScreen);
    } else {
      // 👉 User already logged in → go to Home
      Navigator.pushReplacementNamed(context, RouteNames.home);
    }
  }
}
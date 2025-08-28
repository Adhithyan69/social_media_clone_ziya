import 'package:flutter/material.dart';

class TextConstants {
  // Cloudinary
  static const String cloudName = "dxg2jx1ku";
  static const String cloudinaryApiKey = "948631856474562";
  static const String cloudinaryApiSecret = "oQVYWZ4-aPfKJ1o3jymbv9s0eD4";

  // SharedPreferences keys
  static const String keyLoggedIn = "logged_in";
  static const String keyUserId = "user_id";

  // Routes
  static const String routeLogin = "/login";
  static const String routeSignup = "/signup";
  static const String routeFeed = "/feedScr";
  static const String routeAddPost = "/addPost";

  // Colors
  static const Color primaryColor = Colors.teal;
  static const Color accentColor = Colors.tealAccent;
  static const Color logOutClr = Colors.redAccent;
  static const Color darkBackground = Color(0xFF121212);

  // UI text
  static const String textNoPosts = "No posts yet";
  static const String appName = "Social Media";
  static const String addPost = "Add Post";
  static const String textCreateAc = "Create your account";
  static const String textWelcome = "Welcome Back";
  static const String alreadyHaveAnAc = "Already have an account?";
  static const String textLogOutMsg = "Are you sure you want to logout?";
  static const String textTapToPickImage = "Tap to pick image";
}

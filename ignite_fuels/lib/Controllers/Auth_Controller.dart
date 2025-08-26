import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../Core/app_theme.dart';

class SignInController extends GetxController {
  var email = ''.obs;
  var password = ''.obs;

  void updateEmail(String value) {
    email.value = value;
  }

  void updatePassword(String value) {
    password.value = value;
  }

  Future<User?> signInWithEmailAndPassword(BuildContext context) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.value,
        password: password.value,
      );

      User? user = userCredential.user;
      Navigator.pop(context);

      if (user != null && !user.emailVerified) {
        Get.snackbar(
          "Email Not Verified",
          "Please verify your email before signing in.",
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppTheme.background,
          colorText: AppTheme.primaryColor,
          borderRadius: 12.0,
          margin: const EdgeInsets.all(12.0),
          duration: const Duration(seconds: 4),
          animationDuration: const Duration(milliseconds: 300),
          borderWidth: 2.0,
          borderColor: AppTheme.primaryColor,
        );
        FirebaseAuth.instance.signOut();
        return null;
      }
      return user;
    }on FirebaseAuthException catch (e) {
      Navigator.pop(context);

      String errorMessage = "Please enter your register username & password.";
      if (e.code == 'user-not-found') {
        errorMessage = "No user found for that email.";
      } else if (e.code == 'wrong-password') {
        errorMessage = "Incorrect password! Please enter correct password.";
      } else if (e.code == 'invalid-email') {
        errorMessage = "The email address is invalid.";
      } else if (e.code == 'too-many-requests') {
        errorMessage = "Too many attempts. Please try again later.";
      }

      Get.snackbar("Error", errorMessage,
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppTheme.background,
        colorText: AppTheme.primaryColor,
        borderRadius: 12.0,
        margin: const EdgeInsets.all(12.0),
        duration: const Duration(seconds: 4),
        animationDuration: const Duration(milliseconds: 300),
        borderWidth: 2.0,
        borderColor: AppTheme.primaryColor,
      );
      return null;
    } catch (e) {
      Navigator.pop(context);

      if (e.toString().contains("firebase_auth/channel error")) {
        Get.snackbar(
          "Connection Error",
          "There was an issue connecting to Firebase. Please check your internet connection or try again later.",
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppTheme.background,
          colorText: AppTheme.primaryColor,
          borderRadius: 12.0,
          margin: const EdgeInsets.all(12.0),
          duration: const Duration(seconds: 4),
          animationDuration: const Duration(milliseconds: 300),
          borderWidth: 2.0,
          borderColor: AppTheme.primaryColor,
        );
      } else {
        Get.snackbar("Error", "Something went wrong. Please try again.",
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppTheme.background,
          colorText: AppTheme.primaryColor,
          borderRadius: 12.0,
          margin: const EdgeInsets.all(12.0),
          duration: const Duration(seconds: 4),
          animationDuration: const Duration(milliseconds: 300),
          borderWidth: 2.0,
          borderColor: AppTheme.primaryColor,
        );
      }
      return null;
    }
  }

  Future<User?> signInWithGoogle(BuildContext context) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      final GoogleSignIn googleSignIn = GoogleSignIn();
      await googleSignIn.signOut();
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        Navigator.pop(context);
        return null;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      Navigator.pop(context);

      User? user = userCredential.user;
      if (user != null && !user.emailVerified) {

        Get.snackbar(
          "Email Not Verified",
          "Please verify your email before signing in.",
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppTheme.background,
          colorText: AppTheme.primaryColor,
          borderRadius: 12.0,
          margin: const EdgeInsets.all(12.0),
          duration: const Duration(seconds: 4),
          animationDuration: const Duration(milliseconds: 300),
          borderWidth: 2.0,
          borderColor: AppTheme.primaryColor,        );
        FirebaseAuth.instance.signOut();
        return null;
      }

      return user;
    } catch (e) {
      Navigator.pop(context);
      print("Google Sign-In Error: ${e.toString()}");
      Get.snackbar("Error", "Failed to sign in with Google",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppTheme.background,
        colorText: AppTheme.primaryColor,
        borderRadius: 12.0,
        margin: const EdgeInsets.all(12.0),
        duration: const Duration(seconds: 4),
        animationDuration: const Duration(milliseconds: 300),
        borderWidth: 2.0,
        borderColor: AppTheme.primaryColor,
      );
      return null;
    }
  }
}

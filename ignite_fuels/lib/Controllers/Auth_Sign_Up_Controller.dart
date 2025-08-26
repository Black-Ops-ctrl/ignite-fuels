import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Authentication/Auth_Sign_In.dart';
import '../Core/app_theme.dart';

class CreateOneController extends GetxController {
  var email = ''.obs;
  var firstName = ''.obs;
  var lastName = ''.obs;
  var password = ''.obs;
  var isLoading = false.obs;

  void updateEmail(String value) => email.value = value;
  void updateFirstName(String value) => firstName.value = value;
  void updateLastName(String value) => lastName.value = value;
  void updatePassword(String value) => password.value = value;

  Future<void> registerUser(BuildContext context) async {
    try {
      // Step 1: Check if any fields are empty
      if (email.value.isEmpty || firstName.value.isEmpty || lastName.value.isEmpty || password.value.isEmpty) {
        Get.snackbar("Error", "Please complete all fields.",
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
        return;
      }

      if (password.value.length < 6) {
        Get.snackbar("Error", "The password provided is too weak.",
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
        return;
      }

      isLoading.value = true;

      UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.value,
        password: password.value,
      );

      User? user = userCredential.user;

      if (user != null) {
        print("🔥 Sending verification email to ${user.email}");
        await user.updateProfile(
          displayName: '${firstName.value} ${lastName.value}',
        );

        if (!user.emailVerified) {
          print("🔥 Sending verification email to ${user.email}");
          await user.sendEmailVerification();
          Get.snackbar(
            "Verify Your Email",
            "A verification email has been sent to ${email.value}. Please verify before signing in.",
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

        Get.offAll(() => SignInScreen());
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage = "An error occurred. Please try again.";
      if (e.code == 'email-already-in-use') {
        errorMessage = "The email address is already in use by another account.";
      } else if (e.code == 'invalid-email') {
        errorMessage = "The email address is not valid.";
      } else if (e.code == 'weak-password') {
        errorMessage = "The password provided is too weak.";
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
    } catch (e) {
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
    } finally {
      isLoading.value = false;
    }
  }
}

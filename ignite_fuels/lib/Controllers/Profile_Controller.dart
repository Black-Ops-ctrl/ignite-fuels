import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../Core/app_theme.dart';

class ProfileController extends GetxController {
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();

  var profileImage = Rx<File?>(null);

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      profileImage.value = File(pickedFile.path);
    } else {
      Get.snackbar('No Image', 'No image was selected',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppTheme.background,
        colorText: AppTheme.primaryColor,
        borderRadius: 12.0,
        margin: EdgeInsets.all(12.0),
        duration: Duration(seconds: 4),
        animationDuration: Duration(milliseconds: 300),
        borderWidth: 2.0,
      );
    }
  }

  void logout() {
    Get.snackbar(
        "Logout",
        "User logged out successfully",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppTheme.background,
        colorText: AppTheme.primaryColor,
        borderRadius: 12.0,
        margin: EdgeInsets.all(12.0),
        duration: Duration(seconds: 4),
        animationDuration: Duration(milliseconds: 300),
        borderWidth: 2.0,
        borderColor: AppTheme.primaryColor
    );
  }
}
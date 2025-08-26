import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../Core/app_styles.dart';
import '../core/app_theme.dart';
import 'Confirmation_email.dart';

class ForgotPwdController extends GetxController {
  var email = ''.obs;

  void updateEmail(String value) {
    email.value = value.trim();
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }
}

class ForgotPwd extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgotPwdController());

    return Scaffold(
      body: Stack(
        children: [
          /// 🌆 Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/w1.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🧾 Foreground Content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 140.h,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Ink(
                          decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: Icon(Icons.arrow_back, color: AppTheme.button),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                  Transform.translate(
                    offset: Offset(0, -20.h),
                    child: Text(
                      'Forgot Password',
                      style: AppTextStyles.large.copyWith(color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  TextField(
                    onChanged: controller.updateEmail,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Enter Email Address',
                      hintStyle: TextStyle(color: Colors.white),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22.r),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22.r),
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.button,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25.r),
                        ),
                      ),
                      onPressed: () {
                        final email = controller.email.value;

                        if (email.isEmpty) {
                          Get.snackbar(
                            "Error",
                            "Please enter your email address.",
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

                        if (!controller.isValidEmail(email)) {
                          Get.snackbar(
                            "Invalid Email",
                            "Please enter a valid email address.",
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

                        // Proceed to next screen
                        Get.to(() => pwdreset(),
                          transition: Transition.rightToLeft,
                          duration: Duration(milliseconds: 500),
                        );
                      },
                      child: Text(
                        'Continue',
                        style: AppTextStyles.small1.copyWith(color: AppTheme.secondaryColor),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

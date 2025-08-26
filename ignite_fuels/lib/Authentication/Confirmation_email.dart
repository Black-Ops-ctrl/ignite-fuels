import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../Core/app_styles.dart';
import '../core/app_theme.dart';
import 'Auth_Sign_In.dart';

class PasswordResetController extends GetxController {}

class pwdreset extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🌆 Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/w0.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🧾 Foreground Content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 80.h),
                Image.asset(
                  'assets/images/tick.png',
                  height: 80.h,
                ),
                SizedBox(height: 20.h),
                Text(
                  'We Sent you an Email to reset your password',
                  style: AppTextStyles.large.copyWith(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20.h),
                ElevatedButton(
                  onPressed: () {
                    Get.to(() => SignInScreen(),
                      transition: Transition.rightToLeft,
                      duration: Duration(milliseconds: 500),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.button,
                    padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 15.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                  ),
                  child: Text(
                    'Return to Login',
                    style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor),
                  ),
                ),
                SizedBox(height: 50.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

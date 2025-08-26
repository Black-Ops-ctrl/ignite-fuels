import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Screens/Home/Home_Screen.dart';
import '../Controllers/Auth_Controller.dart';
import '../Core/app_styles.dart';
import '../core/app_theme.dart';
import 'Auth_Sign_up.dart';

class SignInScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignInController());

    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/w1.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Main Content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 100.h),
                  Text(
                    'Sign in',
                    style: AppTextStyles.large1.copyWith(color: AppTheme.primaryColor),
                  ),
                  SizedBox(height: 30.h),
                  // Email TextField
                  TextField(
                    onChanged: controller.updateEmail,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Email Address',
                      hintStyle: const TextStyle(color: Colors.white),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22.r),
                        borderSide: const BorderSide(color: Colors.white),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22.r),
                        borderSide: const BorderSide(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  // Password TextField
                  TextField(
                    onChanged: controller.updatePassword,
                    obscureText: true,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Password',
                      hintStyle: const TextStyle(color: Colors.white),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22.r),
                        borderSide: const BorderSide(color: Colors.white),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22.r),
                        borderSide: const BorderSide(color: Colors.white, width: 2),
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),
                  // Sign-In Button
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
                      onPressed: () async {
                        final user = await controller.signInWithEmailAndPassword(context);
                        if (user != null) {
                          print("Signed in as: ${user.displayName}");
                           Get.offAll(() => HomeScreen(),
                             transition: Transition.rightToLeft,
                             duration: Duration(milliseconds: 500),
                           );
                        }
                      },
                      child: Text(
                        'Continue',
                        style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),

                  SocialButton(
                    text: 'Continue With Apple',
                    iconPath: 'assets/images/apple.png',
                    onPressed: () {},
                  ),

                  SizedBox(height: 10.h),

                  SocialButton(
                    text: 'Continue With Google',
                    iconPath: 'assets/images/google.png',
                    onPressed: () async {
                      final user = await controller.signInWithGoogle(context);
                      if (user != null) {
                        print("Signed in as: ${user.displayName}");
                         Get.to(() => HomeScreen(),
                           transition: Transition.rightToLeft,
                           duration: Duration(milliseconds: 500),
                         );
                      }
                    },
                  ),

                  SizedBox(height: 10.h),

                  SocialButton(
                    text: 'Continue With Facebook',
                    iconPath: 'assets/images/facebook.png',
                    onPressed: () {
                      // You can implement Facebook login here
                    },
                  ),

                  SizedBox(height: 10.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an Account? ",
                        style: AppTextStyles.small1.copyWith(color: AppTheme.button),
                      ),
                      TextButton(
                        onPressed: () {
                          Get.to(() => createone(),
                            transition: Transition.rightToLeft,
                            duration: Duration(milliseconds: 500),
                          );
                        },
                        child: Text(
                          'Create One',
                          style: AppTextStyles.small1.copyWith(color: AppTheme.primaryColor),
                        ),
                      ),
                    ],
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

class SocialButton extends StatelessWidget {
  final String text;
  final String iconPath;
  final VoidCallback onPressed;

  const SocialButton({
    required this.text,
    required this.iconPath,
    required this.onPressed,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[200],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.r),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              iconPath,
              width: 24.w,
              height: 24.h,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.error, color: Colors.red);
              },
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                text,
                style: AppTextStyles.small1.copyWith(color: AppTheme.secondaryColor),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

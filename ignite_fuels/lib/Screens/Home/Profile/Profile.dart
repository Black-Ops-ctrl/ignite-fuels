import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ignite_fuels/Authentication/Auth_Sign_In.dart';

import '../../../Controllers/Profile_Controller.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());
  final User? user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    // Preload fields with Firebase data
    final String fullName = user?.displayName ?? "User Name";
    final String email = user?.email ?? "No Email";
    final String phone = user?.phoneNumber ?? "05443332211";
    final String? photoUrl = user?.photoURL;

    controller.nameController.text = fullName;
    controller.emailController.text = email;
    controller.phoneController.text = phone;

    return ScreenUtilInit(
      designSize: Size(360, 690),
      builder: (context, child) {
        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            title: Text(
              'Profile',
              style: AppTextStyles.medium1.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            centerTitle: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/w0.png',
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16.0.w),
                child: Column(
                  children: [
                    SizedBox(height: 80.h),
                    Center(
                      child: Stack(
                        children: [
                          Obx(() {
                            if (controller.profileImage.value != null) {
                              return CircleAvatar(
                                radius: 60.r,
                                backgroundImage:
                                FileImage(controller.profileImage.value!),
                              );
                            } else if (photoUrl != null) {
                              return CircleAvatar(
                                radius: 60.r,
                                backgroundImage: NetworkImage(photoUrl),
                              );
                            } else {
                              return CircleAvatar(
                                radius: 60.r,
                                backgroundColor: AppTheme.primaryColor.withOpacity(0.2),
                                child: Icon(Icons.person,
                                    color: AppTheme.primaryColor, size: 40.sp),
                              );
                            }
                          }),
                          Positioned(
                            bottom: 0,
                            right: 5.w,
                            child: GestureDetector(
                              onTap: controller.pickImage,
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppTheme.background,
                                ),
                                padding: EdgeInsets.all(5.w),
                                child: Icon(
                                  Icons.camera_alt,
                                  color: AppTheme.button,
                                  size: 20.sp,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 50.h),
                    buildTextField(
                      controller: controller.nameController,
                      hint: "Name",
                      icon: Icons.person,
                    ),
                    SizedBox(height: 16.h),
                    buildTextField(
                      controller: controller.emailController,
                      hint: "Email",
                      icon: Icons.email,
                    ),
                    SizedBox(height: 16.h),
                    buildTextField(
                      controller: controller.phoneController,
                      hint: "Phone Number",
                      icon: Icons.phone,
                    ),
                    Spacer(),
                    ElevatedButton.icon(
                      onPressed: () async {
                        controller.logout();
                        Get.offAll(() => SignInScreen(),
                          transition: Transition.rightToLeft,
                          duration: Duration(milliseconds: 500),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.button,
                        side: BorderSide(color: AppTheme.secondaryColor),
                        padding: EdgeInsets.symmetric(
                            horizontal: 54.w, vertical: 14.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(32.r),
                        ),
                      ),
                      icon: Icon(Icons.logout,
                          color: AppTheme.secondaryColor, size: 24.sp),
                      label: Text(
                        'LOGOUT',
                        style: AppTextStyles.medium.copyWith(
                          color: AppTheme.secondaryColor,
                        ),
                      ),
                    ),
                    SizedBox(height: 25.h),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      style: TextStyle(color: AppTheme.primaryColor, fontSize: 16.sp),
      enabled: false,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: AppTheme.button, size: 20.sp),
        hintText: hint,
        hintStyle: TextStyle(color: AppTheme.primaryColor, fontSize: 14.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32.r),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32.r),
          borderSide: BorderSide(color: AppTheme.primaryColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32.r),
          borderSide: BorderSide(color: AppTheme.primaryColor),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignite_fuels/Controllers/Digital_Wallet_Controller.dart';
import 'package:ignite_fuels/Screens/Home/Digital_Wallet/Digital_Wallet_Tiles.dart';

import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

class DigitalWalletScreen extends StatelessWidget {
  final DigitalWalletController controller = Get.put(DigitalWalletController());

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(360, 690),
      builder: (context, child) {
        return Scaffold(
          body: Stack(
            children: [
              // Background image
              Positioned.fill(
                child: Image.asset(
                  'assets/images/w0.png',
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(
                bottom: 20.h,
                left: 5.w,
                right: 5.w,
                child: Container(
                  padding: EdgeInsets.all(32.r),
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Digital Wallet",
                        style: AppTextStyles.large.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      SizedBox(height: 5.h),

                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        childAspectRatio: 1.4,
                        crossAxisSpacing: 20.w,
                        mainAxisSpacing: 20.h,
                        physics: NeverScrollableScrollPhysics(),
                        children: [
                          WalletTile(iconPath: "assets/icons/payment/p1.png", text: "Jazz Cash & Easypaisa"),
                          WalletTile(iconPath: "assets/icons/payment/p3.png", text: "Credit Card"),
                          WalletTile(iconPath: "assets/icons/payment/p6.png", text: "Driving License"),
                          WalletTile(iconPath: "assets/icons/payment/p5.png", text: "My Booking"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
               top : 60.h,
                left: 10.w,
                right: 10.w,
                child: Container(
                  height: 165.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32.r),
                    image: DecorationImage(
                      image: AssetImage("assets/images/slide2.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

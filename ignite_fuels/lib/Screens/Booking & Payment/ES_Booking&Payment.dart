import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';
import '../../Controllers/ES_Booking&Payment_Controller.dart';
import '../Booking_Confirmation_Screen/ES_Booking_Confirmation.dart';

class ESBookingPaymentScreen extends StatelessWidget {
  final ESBookingPaymentController ESPaymentController = Get.put(ESBookingPaymentController());

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (context, child) {
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/w0.png',
                  fit: BoxFit.cover,
                ),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(6.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 5.h),

                      /// Header Row
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => Get.back(),
                            icon: Icon(Icons.arrow_back, color: AppTheme.button),
                          ),
                          Expanded(
                            child: Center(
                              child: Text(
                                "Choose Payment",
                                style: AppTextStyles.medium1.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 32),
                        ],
                      ),

                      SizedBox(height: 25.h),

                      /// Payment Options
                      Obx(() => Column(
                        children: [
                          _buildPaymentTile("assets/icons/payment/p1.png", "Jazz Cash & Easypaisa"),
                          SizedBox(height: 12.h),
                          _buildPaymentTile("assets/icons/payment/p3.png", "VISA Card"),
                          SizedBox(height: 12.h),
                          _buildPaymentTile("assets/icons/payment/p6.png", "Master Card"),
                          SizedBox(height: 12.h),
                          _buildPaymentTile("assets/icons/booking/booking.png", "Cash"),
                        ],
                      )),
                    ],
                  ),
                ),
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 40.0, left: 70.0, right: 70.0),
                  child: ElevatedButton(
                    onPressed: () {
                      if (ESPaymentController .selectedPaymentMethod.value.isEmpty) {
                        Get.snackbar(
                          'Error',
                          'Please select a payment method before proceeding.',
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

                      Get.to(() => ESBookingConfirmationScreen(),
                        transition: Transition.rightToLeft,
                        duration: Duration(milliseconds: 500),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.button,
                      foregroundColor: AppTheme.secondaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      minimumSize: Size(double.infinity, 50),
                    ),
                    child: Text(
                      "NEXT",
                      style: AppTextStyles.Boldtext.copyWith(fontWeight: FontWeight.w700),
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

  Widget _buildPaymentTile(String iconPath, String text) {
    bool isSelected = ESPaymentController .selectedPaymentMethod.value == text;

    return GestureDetector(
      onTap: () => ESPaymentController .setPaymentMethod(text),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green.withOpacity(0.2) : Color(0xFF0BEFB7).withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.greenAccent : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Image.asset(iconPath, width: 35, height: 35, fit: BoxFit.contain),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: AppTextStyles.medium.copyWith(color: AppTheme.primaryColor),
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: Colors.greenAccent),
          ],
        ),
      ),
    );
  }
}

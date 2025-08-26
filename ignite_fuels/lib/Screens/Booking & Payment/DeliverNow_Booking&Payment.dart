import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';
import '../../Controllers/DeliverNow_Booking&Payment_Controller.dart';
import '../Booking_Confirmation_Screen/DeliverNow_Booking_Confirmation.dart';

class DeliverNowBookingPayment extends StatelessWidget {
  final DeliverNowBookingPaymentController DNbookingController = Get.put(DeliverNowBookingPaymentController());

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
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => Get.back(),
                            icon: Icon(Icons.arrow_back, color: AppTheme.button),
                          ),
                          Expanded(
                            child: Center(
                              child: Text(
                                "Payment",
                                style: AppTextStyles.medium1.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 40),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      Container(
                        height: 70,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.local_gas_station, color: AppTheme.button),
                            SizedBox(width: 20),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    backgroundColor: AppTheme.secondaryColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                    ),
                                    builder: (_) {
                                      return Container(
                                        height: 250,
                                        child: Column(
                                          children: [
                                            SizedBox(height: 10),
                                            Text(
                                              "Select Quantity",
                                              style: TextStyle(
                                                color: AppTheme.button,
                                                fontSize: 24,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Expanded(
                                              child: CupertinoPicker(
                                                backgroundColor: Colors.black,
                                                itemExtent: 30,
                                                scrollController: FixedExtentScrollController(
                                                  initialItem: DNbookingController.selectedLitres.value.isEmpty
                                                      ? 0
                                                      : (int.tryParse(DNbookingController.selectedLitres.value) ?? 5) - 5,
                                                ),
                                                onSelectedItemChanged: (index) {
                                                  int litres = index + 5;
                                                  DNbookingController.selectedLitres.value = '$litres';
                                                },
                                                children: List.generate(
                                                  56,
                                                      (i) => Center(
                                                    child: Text(
                                                      '${i + 5}',
                                                      style: TextStyle(color: AppTheme.primaryColor),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Obx(() => Text(
                                  DNbookingController.selectedLitres.value.isEmpty
                                      ? 'Fuel Quantity'
                                      : DNbookingController.selectedLitres.value,
                                  style: AppTextStyles.medium.copyWith(color: AppTheme.primaryColor),
                                )),
                              ),
                            ),
                            Icon(Icons.keyboard_arrow_down, color: AppTheme.button),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Obx(() => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: ["Petrol", "High Octane", "Diesel"].map((fuel) {
                          bool isSelected = DNbookingController.selectedFuelType.value == fuel;
                          return ChoiceChip(
                            label: Text(fuel),
                            selected: isSelected,
                            selectedColor: Colors.red,
                            onSelected: (_) => DNbookingController.selectedFuelType.value = fuel,
                            labelStyle: TextStyle(color: isSelected ? Colors.white : AppTheme.greyText),
                          );
                        }).toList(),
                      )),
                      SizedBox(height: 20.h),
                      Center(
                        child: Text(
                          "Choose Payment Mode",
                          style: AppTextStyles.medium1.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(height: 25.h),
                      Obx(() => GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        childAspectRatio: 1.8,
                        crossAxisSpacing: 20.w,
                        mainAxisSpacing: 20.h,
                        physics: NeverScrollableScrollPhysics(),
                        children: [
                          _buildPaymentTile("assets/icons/payment/p1.png", "Jazz Cash & Easypaisa"),
                          _buildPaymentTile("assets/icons/payment/p3.png", "VISA Card"),
                          _buildPaymentTile("assets/icons/payment/p6.png", "Master Card"),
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
                      if (
                      DNbookingController.selectedLitres.value.isEmpty ||
                          DNbookingController.selectedFuelType.value.isEmpty ||
                          DNbookingController.selectedPaymentMethod.value.isEmpty) {
                        Get.snackbar(
                          'Error',
                          'Please fill all fields before proceeding.',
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
                      Get.to(() => DeliverNowBookingConfirmationScreen (),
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
    bool isSelected = DNbookingController.selectedPaymentMethod.value == text;
    return GestureDetector(
      onTap: () => DNbookingController.selectedPaymentMethod.value = text,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? Colors.green.withOpacity(0.2) : Color(0xFF0BEFB7).withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.greenAccent : Colors.transparent,
            width: 2,
          ),
        ),
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(iconPath, width: 35, height: 35, fit: BoxFit.contain),
            SizedBox(height: 5),
            Text(
              text,
              textAlign: TextAlign.center,
              style: AppTextStyles.small.copyWith(color: AppTheme.primaryColor),
            ),
          ],
        ),
      ),
    );
  }
}
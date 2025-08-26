import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignite_fuels/Screens/Booking_Confirmation_Screen/Booking_Confirmation.dart';
import 'package:intl/intl.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';
import '../../Controllers/Booking_Payment_Controller.dart';
import '../../Controllers/My_Vehicle_Controller.dart';

class BookingPaymentScreen extends StatelessWidget {
  final MyVehicleController vehicleController = Get.put(MyVehicleController());
  final BookingController bookingController = Get.put(BookingController());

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
                                "Booking & Payment",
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

                      SizedBox(height: 12.h),

                      /// Booking Date Picker
                      Container(
                        height: 70,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.calendar_today, color: AppTheme.button),
                            SizedBox(width: 20),
                            Expanded(
                              child: GestureDetector(
                                onTap: () async {
                                  DateTime? pickedDate = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime.now(),
                                    lastDate: DateTime(2101),
                                    builder: (context, child) {
                                      return Theme(
                                        data: ThemeData.dark().copyWith(
                                          dialogBackgroundColor: AppTheme.secondaryColor,
                                          colorScheme: ColorScheme.dark(
                                            primary: AppTheme.button,
                                            onPrimary: AppTheme.primaryColor,
                                            surface: AppTheme.secondaryColor,
                                            onSurface: AppTheme.primaryColor,
                                          ),
                                          textButtonTheme: TextButtonThemeData(
                                            style: TextButton.styleFrom(
                                              foregroundColor: AppTheme.button,
                                            ),
                                          ),
                                        ),
                                        child: child!,
                                      );
                                    },
                                  );
                                  if (pickedDate != null) {
                                    bookingController.selectedDate.value =
                                        DateFormat('dd-MM-yyyy').format(pickedDate);
                                  }
                                },
                                child: Obx(() => Text(
                                  bookingController.selectedDate.value.isEmpty
                                      ? 'Booking Date'
                                      : bookingController.selectedDate.value,
                                  style: AppTextStyles.medium.copyWith(
                                      color: AppTheme.primaryColor),
                                )),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 10.h),

                      Container(
                        height: 70,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.access_time, color: AppTheme.button),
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
                                              "Select Time",
                                              style: TextStyle(
                                                color: AppTheme.button,
                                                fontSize: 24,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Expanded(
                                              child: CupertinoPicker(
                                                backgroundColor: Colors.black,
                                                itemExtent: 25,
                                                scrollController: FixedExtentScrollController(
                                                  initialItem: bookingController.selectedTime.value.isEmpty
                                                      ? 0
                                                      : int.parse(bookingController.selectedTime.value.split(":")[0]),
                                                ),
                                                onSelectedItemChanged: (index) {
                                                  String selected = '${index.toString().padLeft(2, '0')}:00';
                                                  bookingController.selectedTime.value = selected;
                                                },
                                                children: List.generate(
                                                  24,
                                                      (i) => Center(
                                                    child: Text(
                                                      '${i.toString().padLeft(2, '0')}:00',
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
                                  bookingController.selectedTime.value.isEmpty
                                      ? 'Select Time'
                                      : bookingController.selectedTime.value,
                                  style: AppTextStyles.medium.copyWith(
                                      color: AppTheme.primaryColor),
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
                        children: ["Morning", "Afternoon", "Night"].map((period) {
                          bool isSelected = bookingController.selectedTimeOfDay.value == period;
                          return ChoiceChip(
                            label: Text(period),
                            selected: isSelected,
                            selectedColor: Colors.red,
                            onSelected: (_) => bookingController.selectedTimeOfDay.value = period,
                            labelStyle: TextStyle(color: isSelected ? Colors.white : AppTheme.greyText),
                          );
                        }).toList(),
                      )),

                      SizedBox(height: 10.h),

                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppTheme.secondaryColor.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.directions_car, color: AppTheme.button),
                            SizedBox(width: 20),
                            Expanded(
                              child: Obx(() => DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  isExpanded: true,
                                  value: bookingController.selectedVehicle.value.isEmpty
                                      ? null
                                      : bookingController.selectedVehicle.value,
                                  hint: Text(
                                    "Select Vehicle",
                                    style: AppTextStyles.medium.copyWith(
                                      color: AppTheme.primaryColor,
                                    ),
                                  ),
                                  dropdownColor: AppTheme.secondaryColor,
                                  icon: Icon(Icons.keyboard_arrow_down, color: AppTheme.button),
                                  items: vehicleController.vehicles.map((vehicle) {
                                    String name = vehicle['name'] ?? '';
                                    String regNo = vehicle['regNo'] ?? '';
                                    String brand = vehicle['brand'] ?? '';
                                    String displayText = '$name - $regNo';

                                    return DropdownMenuItem<String>(
                                      value: displayText,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              name,
                                              style: TextStyle(color: Colors.red),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                regNo,
                                                style: TextStyle(
                                                  color: AppTheme.primaryColor,
                                                  fontSize: 16,
                                                ),
                                              ),
                                              SizedBox(width: 6),
                                              Image.asset(
                                                'assets/brands/$brand.png',
                                                width: 30,
                                                height: 30,
                                                errorBuilder: (_, __, ___) => SizedBox(),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) => bookingController.selectedVehicle.value = val!,
                                ),
                              )),
                            ),
                          ],
                        ),
                      ),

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

                      /// Payment Grid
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
                      // Validation: Check if any required field is empty
                      if (bookingController.selectedDate.value.isEmpty ||
                          bookingController.selectedTime.value.isEmpty ||
                          bookingController.selectedTimeOfDay.value.isEmpty ||
                          bookingController.selectedVehicle.value.isEmpty ||
                          bookingController.selectedPaymentMethod.value.isEmpty) {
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
                        return; // Stop execution here
                      }

                      // Navigate only if all fields are filled
                      Get.to(() => BookingConfirmationScreen(),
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

  /// 🔵 Payment Tile Builder
  Widget _buildPaymentTile(String iconPath, String text) {
    bool isSelected = bookingController.selectedPaymentMethod.value == text;
    return GestureDetector(
      onTap: () => bookingController.selectedPaymentMethod.value = text,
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
            Text(text,
              textAlign: TextAlign.center,
              style: AppTextStyles.small.copyWith(color: AppTheme.primaryColor),
            ),
          ],
        ),
      ),
    );
  }
}

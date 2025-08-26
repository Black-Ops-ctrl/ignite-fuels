import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Core/app_styles.dart';
import '../../../Controllers/Booking_Confirmation.dart';
import '../../../Core/app_theme.dart';

class MyBookingScreen extends StatelessWidget {
  final BookingConfirmationController controller = Get.put(BookingConfirmationController());


  MyBookingScreen({super.key});

  Future<bool> showDeleteConfirmationDialog(BuildContext context) async {
    final confirmDelete = await Get.defaultDialog<bool>(
      title: "Delete Booking",
      titleStyle: AppTextStyles.Boldtext.copyWith(
        fontWeight: FontWeight.bold,
        color: AppTheme.button,
      ),
      middleText: "Do you want to delete \n this Booking?",
      middleTextStyle: AppTextStyles.Boldtext.copyWith(
        color: AppTheme.primaryColor,
      ),
      backgroundColor: AppTheme.background,
      radius: 24.r,
      actions: [
        ElevatedButton(
          onPressed: () => Get.back(result: true),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.button,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32.r),
            ),
          ),
          child: Text(
            "Yes",
            style: AppTextStyles.Boldtext.copyWith(color: AppTheme.secondaryColor),
          ),
        ),
        ElevatedButton(
          onPressed: () => Get.back(result: false),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32.r),
            ),
          ),
          child: Text(
            "No",
            style: AppTextStyles.Boldtext.copyWith(color: AppTheme.secondaryColor),
          ),
        ),
      ],
    );
    return confirmDelete ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              "assets/images/w0.png",
              fit: BoxFit.cover,
            ),
          ),

          // Main Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "My Bookings",
                    style: AppTextStyles.medium1.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  SizedBox(height: 20.h),

                  // Booking List
                  Expanded(
                    child: Obx(() {
                      if (controller.bookings.isEmpty) {
                        return Center(
                          child: Text(
                            "No Bookings Available",
                            style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: controller.bookings.length,
                        itemBuilder: (context, index) {
                          final booking = controller.bookings[index];
                          final dateParts = booking.bookingDate.split(',');
                          final day = dateParts.isNotEmpty ? dateParts[0].trim() : '';
                          final monthYear = dateParts.length > 1 ? dateParts[1].trim() : '';

                          return Container(
                            margin: EdgeInsets.only(bottom: 12.h),
                            padding: EdgeInsets.all(4.w),
                            decoration: BoxDecoration(
                              color: AppTheme.background,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color: AppTheme.button, // subtle border color
                                width: 1.5,
                              ),
                              boxShadow: [
                            BoxShadow(
                            color: AppTheme.button,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                            ),
                              ],
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Date + Time Column
                                Column(
                                  children: [
                                    SizedBox(height: 50.h),
                                    Text(
                                      "$day $monthYear",
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.medium.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.button,
                                      ),
                                    ),
                                    SizedBox(height: 15.h),
                                    Text(
                                      booking.bookingTime,
                                      style: AppTextStyles.medium.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: 12.w),

                                // Booking Info Column
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Align(
                                        alignment: Alignment.topRight,
                                        child: GestureDetector(
                                          onTap: () async {
                                            bool confirmed = await showDeleteConfirmationDialog(context);
                                            if (confirmed) {
                                              controller.deleteBooking(index);
                                            }
                                          },
                                          child: Icon(Icons.delete, color: Colors.red, size: 24.sp),
                                        ),
                                      ),
                                      Text(
                                        booking.name,
                                        style: AppTextStyles.large.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.primaryColor,
                                        ),
                                        softWrap: true,
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        booking.city,
                                        style: AppTextStyles.medium.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.primaryColor,
                                        ),
                                        softWrap: true,
                                      ),
                                      Text(
                                        booking.address,
                                        style: AppTextStyles.small1.copyWith(
                                          color: AppTheme.greyText,
                                        ),
                                        softWrap: true,
                                      ),
                                      SizedBox(height: 10.h),
                                      Text(
                                        "Service: ${booking.serviceTypes.join(', ')}",
                                        style: AppTextStyles.small1.copyWith(color: Colors.blue),
                                        softWrap: true,
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        "Payment: ${booking.paymentMethod}",
                                        style: AppTextStyles.small1.copyWith(color: Colors.red),
                                        softWrap: true,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    }),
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

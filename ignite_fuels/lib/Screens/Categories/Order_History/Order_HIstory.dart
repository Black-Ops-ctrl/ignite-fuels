import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Core/app_styles.dart';
import '../../../Controllers/ES_DN_Booking_Confirmation.dart';
import '../../../Core/app_theme.dart';

class OrderHistoryScreen extends StatelessWidget {
  final ESBookingConfirmationController controller =
  Get.put(ESBookingConfirmationController());

  OrderHistoryScreen({super.key});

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
            style:
            AppTextStyles.Boldtext.copyWith(color: AppTheme.secondaryColor),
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
            style:
            AppTextStyles.Boldtext.copyWith(color: AppTheme.secondaryColor),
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
          Positioned.fill(
            child: Image.asset(
              "assets/images/w0.png",
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Order History",
                    style: AppTextStyles.medium1.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Obx(() {
                    final list = controller.bookingList;

                    if (list.isEmpty) {
                      return Expanded(
                        child: Center(
                          child: Text(
                            "Empty Order History",
                            style: AppTextStyles.medium1
                                .copyWith(color: AppTheme.primaryColor),
                          ),
                        ),
                      );
                    }

                    return Expanded(
                      child: ListView.builder(
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          final data = list[index];
                          return Container(
                            margin: EdgeInsets.only(bottom: 12.h),
                            padding: EdgeInsets.all(4.w),
                            decoration: BoxDecoration(
                              color: AppTheme.background,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color: AppTheme.button,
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
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding:
                                  EdgeInsets.only(left: 8.w, right: 12.w),
                                  child: Icon(
                                    Icons.history,
                                    color: AppTheme.button,
                                    size: 48.sp,
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Align(
                                        alignment: Alignment.topRight,
                                        child: GestureDetector(
                                          onTap: () async {
                                            bool confirmed =
                                            await showDeleteConfirmationDialog(
                                                context);
                                            if (confirmed) {
                                              controller.bookingList.removeAt(index);
                                            }
                                          },
                                          child: Icon(Icons.delete,
                                              color: Colors.red, size: 24.sp),
                                        ),
                                      ),
                                      Text(
                                        data['Full Name'] ?? '',
                                        style: AppTextStyles.large.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.primaryColor,
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        data['City'] ?? '',
                                        style: AppTextStyles.medium.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.primaryColor,
                                        ),
                                      ),
                                      Text(
                                        data['Address 1'] ?? '',
                                        style: AppTextStyles.small1
                                            .copyWith(color: AppTheme.greyText),
                                      ),
                                      Text(
                                        data['Address 2'] ?? '',
                                        style: AppTextStyles.small1
                                            .copyWith(color: AppTheme.greyText),
                                      ),
                                      SizedBox(height: 8.h),
                                      Text(
                                        "Service Type: ${data['Service Type'] ?? ''}",
                                        style: AppTextStyles.small1
                                            .copyWith(color: Colors.blue),
                                      ),
                                      if (data.containsKey(
                                          'Fuel Quantity (Litres)') &&
                                          data.containsKey('Fuel Type'))
                                        Padding(
                                          padding: EdgeInsets.only(top: 4.h),
                                          child: Text(
                                            "Fuel: ${data['Fuel Quantity (Litres)']}L - ${data['Fuel Type']}",
                                            style: AppTextStyles.small1
                                                .copyWith(
                                                color:
                                                AppTheme.primaryColor),
                                          ),
                                        ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        "Payment: ${data['Payment Method'] ?? ''}",
                                        style: AppTextStyles.small1
                                            .copyWith(color: Colors.red),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

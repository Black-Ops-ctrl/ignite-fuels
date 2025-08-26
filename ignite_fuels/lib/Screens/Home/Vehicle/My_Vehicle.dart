import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignite_fuels/Controllers/My_Vehicle_Controller.dart';
import 'package:ignite_fuels/Screens/Home/Vehicle/Add_Vehicle.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

class VehicleScreen extends StatelessWidget {
  final MyVehicleController controller = Get.put(MyVehicleController());

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(360, 690),
      builder: (context, child) {
        return Scaffold(
          body: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/w0.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 50.h),
                    Center(
                      child: Text(
                        "My Vehicles",
                        style: AppTextStyles.large.copyWith(color: AppTheme.primaryColor),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Obx(
                          () => ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: controller.vehicles.length,
                        itemBuilder: (context, index) {
                          var vehicle = controller.vehicles[index];

                          return Dismissible(
                            key: Key(vehicle['regNo']!),
                            direction: DismissDirection.endToStart,
                            confirmDismiss: (direction) async {
                              bool? confirmDelete = await Get.defaultDialog(
                                title: "Delete Vehicle",
                                titleStyle: AppTextStyles.Boldtext.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.button,
                                ),
                                middleText: "Do you want to delete \n this vehicle?",
                                middleTextStyle: AppTextStyles.Boldtext.copyWith(
                                  color: AppTheme.primaryColor,
                                ),
                                backgroundColor: AppTheme.background,
                                radius: 24.r, // Rounded corners for dialog
                                actions: [
                                  ElevatedButton(
                                    onPressed: () {
                                      Get.back(result: true); // Confirm delete
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppTheme.button,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(32.r),
                                      ),
                                    ),
                                    child: Text(
                                      "Yes",
                                      style: AppTextStyles.Boldtext.copyWith(
                                        color: AppTheme.secondaryColor,
                                      ),
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      Get.back(result: false);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppTheme.primaryColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(32.r),
                                      ),
                                    ),
                                    child: Text(
                                      "No",
                                      style: AppTextStyles.Boldtext.copyWith(
                                        color: AppTheme.secondaryColor,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                              return confirmDelete ?? false;
                            },
                            onDismissed: (direction) {
                              controller.deleteVehicle(index);
                            },
                            background: Container(
                              color: AppTheme.button,
                              alignment: Alignment.centerRight,
                              padding: EdgeInsets.symmetric(horizontal: 25.w),
                              child: Icon(Icons.delete, color: AppTheme.background, size: 30.sp),
                            ),
                            child: ListTile(
                              contentPadding: EdgeInsets.symmetric(horizontal: 10.w), // Adjust spacing
                              leading: Image.asset(
                                'assets/icons/vehicle/${vehicle['brand']}.png',
                                width: 90.w,
                              ),
                              title: Column(
                                crossAxisAlignment: CrossAxisAlignment.start, // Align text to the left
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    vehicle['name']!,
                                    style: AppTextStyles.Boldtext.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.primaryColor,
                                    ),
                                  ),
                                  SizedBox(height: 4.h), // Add spacing
                                  Text(
                                    vehicle['regNo']!,
                                    style: AppTextStyles.small.copyWith(
                                      color: AppTheme.greyText,
                                    ),
                                  ),
                                  SizedBox(height: 2.h), // Add spacing
                                  Text(
                                    vehicle['phone']!,
                                    style: AppTextStyles.small.copyWith(
                                      color: AppTheme.greyText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Get.dialog(AddVehicleDialog(controller: controller));
            },
            backgroundColor: AppTheme.button,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32.r),
            ),
            child: Icon(Icons.add, size: 30.sp, color: AppTheme.secondaryColor),

          ),
        );
      },
    );
  }
}

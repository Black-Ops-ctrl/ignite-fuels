import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Core/app_theme.dart';
import 'package:ignite_fuels/Screens/Home/Booking/CSBooking.dart';
import '../../../../Controllers/CS_CD_OC_WC_FD_CI_CW_Controller.dart';
import '../../../../Core/app_styles.dart';

class CarServiceScreen extends StatelessWidget {
  final controller = Get.put(ServiceController());

  final List<Map<String, String>> services = [
    {
      'icon': 'assets/icons/carservice/cs1.png',
      'title': 'Basic Service',
      'description': 'Includes essential maintenance for optimal performance.'
    },
    {
      'icon': 'assets/icons/carservice/cs2.png',
      'title': 'Transmission Service',
      'description': 'Includes checking fluid levels and ensuring smooth gear shifting.'
    },
    {
      'icon': 'assets/icons/carservice/cs3.png',
      'title': 'Engine Service',
      'description': 'Involves regular inspection of the air filter, spark plugs, and cooling system.'
    },
    {
      'icon': 'assets/icons/carservice/cs4.png',
      'title': 'Electrical Service',
      'description': 'Involves diagnosing, repairing, and maintaining the electrical systems in a vehicle.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Image.asset(
            'assets/images/w0.png',
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          SafeArea(
            child: Column(
              children: [
                // App Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(Icons.arrow_back, color: AppTheme.button),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            'Car Service',
                            style: AppTextStyles.medium1.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 48),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Please choose the service',
                  style: AppTextStyles.Regulartext.copyWith(color: AppTheme.primaryColor),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    itemCount: services.length,
                    itemBuilder: (context, index) {
                      final item = services[index];
                      return Obx(() {
                        bool selected = controller.isSelected(item['title']!);
                        return Card(
                          color: AppTheme.secondaryColor,
                          margin: EdgeInsets.only(bottom: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(item['icon']!, width: 36, height: 65, color: AppTheme.button),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item['title']!,
                                        style: AppTextStyles.medium.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.primaryColor,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        item['description']!,
                                        style: TextStyle(
                                          color: AppTheme.greyText,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Checkbox(
                                  value: selected,
                                  onChanged: (_) {
                                    controller.toggleService(item['title']!);
                                  },
                                  checkColor: Colors.black,
                                  activeColor: Colors.tealAccent,
                                )
                              ],
                            ),
                          ),
                        );
                      });
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 60.0, left: 70.0, right: 70.0, top: 12.0),
                    child: ElevatedButton(
                      onPressed: () {
                        if (controller.selectedServices.isEmpty) {
                          Get.snackbar(
                            "No Service Selected",
                            "Please select the service from below.",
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
                        } else {
                          Get.to(() => CSBookingScreen(),
                            transition: Transition.rightToLeft,
                            duration: Duration(milliseconds: 500),
                          );
                        }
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
                        style: AppTextStyles.Boldtext.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

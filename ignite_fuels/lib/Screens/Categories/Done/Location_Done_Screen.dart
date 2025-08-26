import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Controllers/CS_CD_OC_WC_FD_CI_CW_Controller.dart';
import 'package:ignite_fuels/Controllers/ES_DN_Booking_Confirmation.dart';
import 'package:ignite_fuels/Screens/GoogleMaps/Location_Screen.dart';
import 'package:ignite_fuels/Screens/Home/Home_Screen.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

class LocationDoneScreen extends StatelessWidget {
  const LocationDoneScreen({super.key});

  Future<bool> _onWillPop() async {
    final ESBookingConfirmationController confirmationController =
    Get.find<ESBookingConfirmationController>();
    confirmationController.addConfirmationToList();
    confirmationController.clearAllBookingControllers();
    Get.offAll(() => HomeScreen(),
      transition: Transition.rightToLeft,
      duration: Duration(milliseconds: 500),
    );
    return false; // Prevent default back navigation
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop, // intercept back button
      child: Scaffold(
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/w0.png',
                fit: BoxFit.cover,
              ),
            ),

            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
                child: Row(
                  children: [
                    const SizedBox(width: 24),
                    Expanded(
                      child: Text(
                        'Order Confirmed',
                        style: AppTextStyles.medium1.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width:30 ),
                  ],
                ),
              ),
            ),

            SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/tick.png',
                        height: 90,
                        width: 90,
                      ),
                      const SizedBox(height: 30),
                      Text(
                        'Your Order\nHas Been Confirmed.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.large.copyWith(
                          color: AppTheme.primaryColor,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 80),

                      ElevatedButton.icon(
                        onPressed: () {
                          final serviceController = Get.find<ServiceController>();
                          final carWashController = Get.find<CarWashController>();
                          final fuelDeliveryController = Get.find<FuelDeliveryController>();
                          final carInspectionController = Get.find<CarInspectionController>();

                          serviceController.clearForm();
                          carWashController.clearForm();
                          fuelDeliveryController.clearForm();
                          carInspectionController.clearForm();

                          Get.offAll(() => LocationScreen(),
                            transition: Transition.rightToLeft,
                            duration: Duration(milliseconds: 500),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.button,
                          foregroundColor: AppTheme.secondaryColor,
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        icon: Icon(
                          Icons.location_pin,
                          color: AppTheme.background,
                        ),
                        label: Text(
                          'View Location',
                          style: AppTextStyles.Boldtext.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

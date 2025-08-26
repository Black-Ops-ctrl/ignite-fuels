import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Screens/Home/Booking/CIBooking.dart';
import 'package:ignite_fuels/Screens/Home/Services/Emergency_Services/Emergency_Services.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';
import 'Car_Detailing/Car_Detailing.dart';
import 'Car_Service/Car_Service.dart';
import 'Car_Wash/Car_Wash.dart';
import 'Fuel_Delivery/Fuel_Delivery.dart';
import 'Oil_Change/Oil_Change.dart';
import 'Wheel_Care/Wheel_Care.dart';

class Service_Tiles_Controller extends GetxController {
  var services = [
    {"title": "Car Service", "icon": "assets/icons/services/carservice.png"},
    {"title": "Car Inspection", "icon": "assets/icons/services/carinspection.png"},
    {"title": "Wheel Care", "icon": "assets/icons/services/wheelcare.png"},
    {"title": "Car Wash", "icon": "assets/icons/services/carwash.png"},
    {"title": "Fuel Delivery", "icon": "assets/icons/services/fueldelivery.png"},
    {"title": "Car Detailing", "icon": "assets/icons/services/cardetailing.png"},
    {"title": "Oil Change", "icon": "assets/icons/services/oilchange.png"},
    {"title": "Emergency Services", "icon": "assets/icons/wheelcare/emergency.png"},
  ].obs;
}

class ServiceTiles extends StatelessWidget {
  final Service_Tiles_Controller controller = Get.put(Service_Tiles_Controller());

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            "Services",
            style: AppTextStyles.medium1.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8.0),
          child: Wrap(
            spacing: 25,
            runSpacing: 15,
            children: [
              _buildServiceButton("Car Service", "assets/icons/services/carservice.png", () {
                Get.to(() => CarServiceScreen(),
                  transition: Transition.rightToLeft,
                  duration: Duration(milliseconds: 500),
                );
              }),
              _buildServiceButton("Car Inspection", "assets/icons/services/carinspection.png", () {
                Get.to(() => CIBookingScreen(),
                  transition: Transition.rightToLeft,
                  duration: Duration(milliseconds: 500),
                );
              }),
              _buildServiceButton("Wheel Care", "assets/icons/services/wheelcare.png", () {
                Get.to(() => WheelCareScreen(),
                  transition: Transition.rightToLeft,
                  duration: Duration(milliseconds: 500),
                );
              }),
              _buildServiceButton("Car Wash", "assets/icons/services/carwash.png", () {
                Get.to(() => CarWashScreen(),
                  transition: Transition.rightToLeft,
                  duration: Duration(milliseconds: 500),
                );
              }),
              _buildServiceButton("Fuel Delivery", "assets/icons/services/fueldelivery.png", () {
                Get.to(() => FuelDeliveryScreen(),
                  transition: Transition.rightToLeft,
                  duration: Duration(milliseconds: 500),
                );
              }),
              _buildServiceButton("Car Detailing", "assets/icons/services/cardetailing.png", () {
                Get.to(() => CarDetailingScreen(),
                  transition: Transition.rightToLeft,
                  duration: Duration(milliseconds: 500),
                );
              }),
              _buildServiceButton("Oil Change", "assets/icons/services/oilchange.png", () {
                Get.to(() => OilChangeScreen(),
                  transition: Transition.rightToLeft,
                  duration: Duration(milliseconds: 500),
                );
              }),
              _buildServiceButton("Emergency Services", "assets/icons/wheelcare/emergency.png", () {
                Get.to(() => EmergencyServiceScreen(),
                  transition: Transition.rightToLeft,
                  duration: Duration(milliseconds: 500),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildServiceButton(String title, String iconPath, VoidCallback onPressed) {
    return SizedBox(
      width: Get.width * 0.42,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.secondaryColor.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextButton(
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 12),
            backgroundColor: Colors.transparent, // Important: no override
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onPressed: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(iconPath, width: 50, height: 25, color: AppTheme.button),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.small.copyWith(
                    color: AppTheme.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



/*import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

class ServiceController extends GetxController {
  var services = [
    {"title": "Car Service", "icon": "assets/icons/services/carservice.png"},
    {"title": "Car Inspection", "icon": "assets/icons/services/carinspection.png"},
    {"title": "Wheel Care", "icon": "assets/icons/services/wheelcare.png"},
    {"title": "Car Wash", "icon": "assets/icons/services/carwash.png"},
    {"title": "Fuel Delivery", "icon": "assets/icons/services/fueldelivery.png"},
    {"title": "Car Detailing", "icon": "assets/icons/services/cardetailing.png"},
    {"title": "Oil Change", "icon": "assets/icons/services/oilchange.png"},
  ].obs;
}

class ServiceTiles extends StatelessWidget {
  final ServiceController controller = Get.put(ServiceController());

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            "Services",
          style: AppTextStyles.medium1.copyWith(
          fontWeight: FontWeight.bold,
          color: AppTheme.primaryColor,
    ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18,vertical: 8.0),
          child: Obx(() => Wrap(
            spacing: 25,
            runSpacing: 15,
            children: controller.services.map((service) {
              return SizedBox(
                width: MediaQuery.of(context).size.width * 0.42,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    backgroundColor: AppTheme.greyText.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset(service["icon"]!,
                          width: 30, height: 25, color: AppTheme.button),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          service["title"]!,
                          style: AppTextStyles.small.copyWith(
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          )),
        ),
      ],
    );
  }
}*/


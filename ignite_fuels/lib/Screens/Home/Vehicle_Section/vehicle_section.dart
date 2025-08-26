import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Controllers/My_Vehicle_Controller.dart';
import 'package:ignite_fuels/Screens/Home/Vehicle/My_Vehicle.dart';
import 'package:ignite_fuels/Screens/Home/Vehicle_Section/vehicle.dart';
import 'package:ignite_fuels/Screens/Home/Vehicle_Section/vehicle_card.dart';

import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

class VehicleSection extends StatelessWidget {
  final MyVehicleController vehicleController = Get.find<MyVehicleController>();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "My Vehicles",
                style: AppTextStyles.medium1.copyWith(fontWeight: FontWeight.bold,color: AppTheme.primaryColor),

              ),
              TextButton(
                onPressed: () {
                  Get.to(() => VehicleScreen(),
                    transition: Transition.rightToLeft,
                    duration: Duration(milliseconds: 500),
                  );
                },
                child: Text(
                  "View all >",
                  style: AppTextStyles.small.copyWith(
                    color: AppTheme.button,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
        Obx(() {
          if (vehicleController.vehicles.isEmpty) {
            return Center(
              child: Text(
                "No Vehicles Added",
                style: AppTextStyles.medium.copyWith(
                  color: AppTheme.primaryColor,
                ),
              ),
            );
          }
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: vehicleController.vehicles.map((vehicle) {
                return VehicleCard(
                  vehicle: Vehicle(
                    carName: vehicle['name'] ?? 'Unknown',
                    brandName: vehicle['brand'] ?? 'Unknown',
                    brandIcon: 'assets/icons/vehicle/${vehicle['brand'] ?? 'default'}.png',
                    registrationNumber: vehicle['regNo'] ?? 'N/A',
                    contactNumber: vehicle['phone'] ?? 'N/A',
                  ),
                );
              }).toList(),
            ),
          );
        }),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Controllers/My_Vehicle_Controller.dart';
import 'package:ignite_fuels/Core/app_theme.dart';
import 'package:ignite_fuels/Screens/Home/Vehicle_Section/vehicle.dart';

import '../../../Core/app_styles.dart';

class VehicleCard extends StatelessWidget {
  final MyVehicleController controller = Get.find<MyVehicleController>();
  final Vehicle vehicle;

  VehicleCard({required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      margin: EdgeInsets.symmetric(horizontal: 8),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppTheme.button.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                vehicle.brandIcon,
                width: 50,
                height: 40,
              ),
              SizedBox(height: 5),
              Text(
                cleanBrandName(vehicle.brandName),
                style: AppTextStyles.small.copyWith(color: AppTheme.primaryColor),
              ),
            ],
          ),
          SizedBox(width: 20),


          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  vehicle.carName,
                  style: AppTextStyles.Boldtext.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.button,
                  ),
                ),
                SizedBox(height:2),
                Text(
                  vehicle.contactNumber,
                  style: AppTextStyles.small.copyWith(color: AppTheme.greyText),
                ),
                SizedBox(height: 4),
                Text(
                  vehicle.registrationNumber,
                  style: AppTextStyles.small.copyWith(color: AppTheme.greyText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  String cleanBrandName(String brand) {
    return brand.replaceAll(RegExp(r'V\d+$', caseSensitive: false), '').trim();
  }
}

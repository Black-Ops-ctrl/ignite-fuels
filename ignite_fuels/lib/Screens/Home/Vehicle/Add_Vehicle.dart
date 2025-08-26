import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignite_fuels/Controllers/My_Vehicle_Controller.dart';
import 'package:ignite_fuels/Core/app_theme.dart';
import '../../../Core/app_styles.dart';

class AddVehicleDialog extends StatefulWidget {
  final MyVehicleController controller;
  AddVehicleDialog({required this.controller});

  @override
  _AddVehicleDialogState createState() => _AddVehicleDialogState();
}

class _AddVehicleDialogState extends State<AddVehicleDialog> with SingleTickerProviderStateMixin {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController regNoController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  String selectedBrand = "V1";

  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    );
    _scaleAnimation = CurvedAnimation(parent: _animationController, curve: Curves.easeInOutBack);
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  bool isValidRegNo(String regNo) {
    final parts = regNo.split('-');
    if (parts.length != 2) return false;
    final letters = parts[0];
    final numbers = parts[1];
    final letterReg = RegExp(r'^[A-Za-z]+$');
    final numberReg = RegExp(r'^[0-9]+$');
    return letterReg.hasMatch(letters) && numberReg.hasMatch(numbers);
  }

  void showError(String message) {
    Get.snackbar(
      "Error",
      message,
      backgroundColor: AppTheme.background,
      colorText: AppTheme.primaryColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        backgroundColor: AppTheme.background,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Add Vehicle",
                  style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor),
                ),
                SizedBox(height: 15.h),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: "Car Name",
                    labelStyle: TextStyle(color: AppTheme.primaryColor),
                    filled: true,
                    fillColor: AppTheme.background,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(18.r)),
                  ),
                  textCapitalization: TextCapitalization.characters,
                  style: TextStyle(color: AppTheme.primaryColor),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: regNoController,
                  decoration: InputDecoration(
                    labelText: "Registration Number",
                    hintText: "LES-1024",
                    hintStyle: TextStyle(color: AppTheme.primaryColor),
                    labelStyle: TextStyle(color: AppTheme.primaryColor),
                    filled: true,
                    fillColor: AppTheme.background,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(18.r)),
                  ),
                  textCapitalization: TextCapitalization.characters,
                  style: TextStyle(color: AppTheme.primaryColor),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: phoneController,
                  decoration: InputDecoration(
                    labelText: "Phone Number",
                    labelStyle: TextStyle(color: AppTheme.primaryColor),
                    filled: true,
                    fillColor: AppTheme.background,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(18.r)),
                  ),
                  keyboardType: TextInputType.phone,
                  style: TextStyle(color: AppTheme.primaryColor),
                ),
                SizedBox(height: 12.h),
                DropdownButtonFormField<String>(
                  value: selectedBrand,
                  dropdownColor: AppTheme.primaryColor,
                  decoration: InputDecoration(
                    labelText: "Select Brand",
                    labelStyle: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold),
                    filled: true,
                    fillColor: AppTheme.background,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(18.r)),
                  ),
                  items: List.generate(11, (index) {
                    String brand = "V${index + 1}";
                    return DropdownMenuItem(
                      value: brand,
                      child: Container(
                        height: 60.h,
                        alignment: Alignment.center,
                        child: Image.asset('assets/icons/vehicle/$brand.png', width: 50.w),
                      ),
                    );
                  }),
                  onChanged: (value) {
                    setState(() {
                      selectedBrand = value!;
                    });
                  },
                  icon: Icon(Icons.keyboard_arrow_down, color: AppTheme.primaryColor, size: 26.sp),
                  menuMaxHeight: 190.h,
                  borderRadius: BorderRadius.circular(24.r),
                  style: TextStyle(color: AppTheme.primaryColor),
                ),
                SizedBox(height: 20.h),
                ElevatedButton(
                  onPressed: () async {
                    final name = nameController.text.trim();
                    final regNo = regNoController.text.trim();
                    final phone = phoneController.text.trim();

                    if (name.isEmpty || regNo.isEmpty || phone.isEmpty) {
                      showError("Please complete all the fields to add your Vehicle.");
                      return;
                    }

                    if (!isValidRegNo(regNo)) {
                      showError("Registration must be in format ABC-1234 with only alphabets before '-' and numbers after");
                      return;
                    }

                    if (phone.length != 11) {
                      showError("Phone number must be 11 digits");
                      return;
                    }

                    widget.controller.addVehicle(name, selectedBrand, regNo, phone);
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.button,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
                    padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 8.h),
                  ),
                  child: Text(
                    "Done",
                    style: AppTextStyles.Boldtext.copyWith(color: AppTheme.secondaryColor),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

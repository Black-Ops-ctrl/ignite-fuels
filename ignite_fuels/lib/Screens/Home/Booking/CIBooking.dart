import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignite_fuels/Core/app_theme.dart';
import '../../../Controllers/CS_CD_OC_WC_FD_CI_CW_Controller.dart';
import '../../../Core/app_styles.dart';
import '../../Booking & Payment/Booking&Payment.dart';

class CIBookingScreen extends StatelessWidget {
  CIBookingScreen({super.key});

  final CarInspectionController controller = Get.find();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController address1Controller = TextEditingController();
  final TextEditingController address2Controller = TextEditingController();
  final TextEditingController modelYearController = TextEditingController();
  final TextEditingController carNameController = TextEditingController();

  // ✅ Capitalize each word
  String capitalizeWords(String text) {
    if (text.isEmpty) return "";
    return text
        .split(' ')
        .map((word) => word.isNotEmpty
        ? word[0].toUpperCase() + word.substring(1).toLowerCase()
        : '')
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/w0.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 8.h),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(Icons.arrow_back, color: AppTheme.button),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 20.w),
                        child: Text(
                          'Car Inspection Booking',
                          style: AppTextStyles.medium1.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(10.w, 0, 10.w, 60.h),
                    child: Column(
                      children: [
                        SizedBox(height: 10.h),

                        // ✅ Only alphabets allowed here
                        _buildTextField(
                          icon: Icons.person,
                          controller: fullNameController,
                          hint: "Full Name",
                          inputFormatters: [
                            CapitalizeWordsInputFormatter(),
                            OnlyAlphabetsInputFormatter(), // ✅
                          ],
                        ),

                        _buildTextField(
                          icon: Icons.location_on,
                          controller: cityController,
                          hint: "City Name",
                          inputFormatters: [CapitalizeWordsInputFormatter()],
                        ),
                        _buildTextField(
                          icon: Icons.account_balance,
                          controller: stateController,
                          hint: "State/Province",
                          inputFormatters: [CapitalizeWordsInputFormatter()],
                        ),
                        _buildTextField(
                          icon: Icons.location_on,
                          controller: address1Controller,
                          hint: "Address Line 01",
                          subHint: "(Example: House#123 Tulip Street)",
                          inputFormatters: [CapitalizeWordsInputFormatter()],
                        ),
                        _buildTextField(
                          icon: Icons.location_on,
                          controller: address2Controller,
                          hint: "Address Line 02",
                          subHint: "(Block A, Springfield Society, Lhr)",
                          inputFormatters: [CapitalizeWordsInputFormatter()],
                        ),
                        _buildTextField(
                          icon: Icons.directions_car,
                          controller: modelYearController,
                          hint: "Model Year",
                        ),
                        _buildTextField(
                          icon: Icons.directions_car,
                          controller: carNameController,
                          hint: "Car Name & Variant",
                          inputFormatters: [CapitalizeWordsInputFormatter()],
                        ),

                        SizedBox(height: 12.h),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 50.0),
                          child: ElevatedButton(
                            onPressed: () {
                              final fullName = fullNameController.text.trim();

                              if (fullName.isEmpty ||
                                  cityController.text.trim().isEmpty ||
                                  stateController.text.trim().isEmpty ||
                                  address1Controller.text.trim().isEmpty ||
                                  address2Controller.text.trim().isEmpty ||
                                  modelYearController.text.trim().isEmpty ||
                                  carNameController.text.trim().isEmpty) {
                                Get.snackbar(
                                  'Incomplete Form',
                                  'Please fill all the fields before proceeding.',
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
                                return;
                              }

                              // ✅ Check for numbers in full name
                              if (RegExp(r'\d').hasMatch(fullName)) {
                                Get.snackbar(
                                  'Invalid Name',
                                  'Full Name must contain only alphabets.',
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
                                return;
                              }

                              controller.saveCarInspectionDetails(
                                fullName: capitalizeWords(fullNameController.text),
                                city: capitalizeWords(cityController.text),
                                state: capitalizeWords(stateController.text),
                                address1: capitalizeWords(address1Controller.text),
                                address2: capitalizeWords(address2Controller.text),
                                modelYear: modelYearController.text,
                                carName: capitalizeWords(carNameController.text),
                              );

                              Get.to(() => BookingPaymentScreen(),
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
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              minimumSize: const Size(double.infinity, 50),
                            ),
                            child: Text(
                              "NEXT",
                              style: AppTextStyles.Boldtext.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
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

  // ✅ UPDATED: Accept inputFormatters
  Widget _buildTextField({
    required IconData icon,
    required TextEditingController controller,
    required String hint,
    String? subHint,
    int maxLines = 1,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppTheme.secondaryColor,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppTheme.button),
                SizedBox(width: 18.w),
                Expanded(
                  child: TextField(
                    controller: controller,
                    maxLines: maxLines,
                    inputFormatters: inputFormatters,
                    style: const TextStyle(color: AppTheme.primaryColor),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                      hintText: hint,
                      hintStyle: const TextStyle(color: AppTheme.greyText),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
            if (subHint != null)
              Padding(
                padding: EdgeInsets.only(left: 40.w),
                child: Text(
                  subHint,
                  style: const TextStyle(
                    color: AppTheme.greyText,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ✅ Input formatter: Capitalize each word
class CapitalizeWordsInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String newText = newValue.text
        .split(' ')
        .map((word) => word.isNotEmpty
        ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
        : '')
        .join(' ');
    return newValue.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}

// ✅ Input formatter: Allow only alphabets and spaces
class OnlyAlphabetsInputFormatter extends TextInputFormatter {
  final RegExp _regExp = RegExp(r'^[a-zA-Z\s]*$');
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (_regExp.hasMatch(newValue.text)) {
      return newValue;
    }
    return oldValue;
  }
}

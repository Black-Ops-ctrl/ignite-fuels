import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Controllers/ES_DN_Booking_Confirmation.dart';
import 'package:ignite_fuels/Controllers/ES_DN_Controller.dart';
import '../../Controllers/DeliverNow_Booking&Payment_Controller.dart';
import '../../Core/app_styles.dart';
import '../../Core/app_theme.dart';
import '../Categories/Done/Location_Done_Screen.dart';

class DeliverNowBookingConfirmationScreen extends StatefulWidget {
  @override
  _DeliverNowBookingConfirmationScreenState createState() =>
      _DeliverNowBookingConfirmationScreenState();
}

class _DeliverNowBookingConfirmationScreenState
    extends State<DeliverNowBookingConfirmationScreen> {
  final ESBookingController bookingController = Get.find<ESBookingController>();
  final DeliverNowBookingPaymentController paymentController =
  Get.find<DeliverNowBookingPaymentController>();
  final ESBookingConfirmationController confirmationController =
  Get.find<ESBookingConfirmationController>();

  bool isLoading = false;

  void _onConfirmPressed() async {
    setState(() {
      isLoading = true;
    });

    // Simulate processing time
    await Future.delayed(Duration(seconds: 3));

    confirmationController.addConfirmationToList();
    confirmationController.clearAllBookingControllers();

    setState(() {
      isLoading = false;
    });

    // Navigate to success screen
    Get.to(() => LocationDoneScreen(),
        transition: Transition.rightToLeft,
        duration: Duration(milliseconds: 500));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/w0.png', fit: BoxFit.cover),
          ),
          SafeArea(
            child: Obx(() {
              final fullName = bookingController.fullName.value;
              final address =
                  "${bookingController.address1.value} ${bookingController.address2.value}";
              final city = bookingController.city.value;
              final serviceType = bookingController.selectedServiceType.value;
              final litres = paymentController.selectedLitres.value;
              final fuelType = paymentController.selectedFuelType.value;
              final paymentMethod = paymentController.selectedPaymentMethod.value;

              return SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(Icons.arrow_back, color: AppTheme.button),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              "Review Your Order",
                              style: AppTextStyles.medium1.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 48),
                      ],
                    ),
                    SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryColor.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabelValue("Name", fullName),
                          _buildLabelValue("Address", address),
                          _buildLabelValue("City", city),
                          _buildLabelValue("Fuel Type", fuelType),
                          _buildLabelValue("Litres", litres),
                          _buildLabelValue("Payment Method", paymentMethod),
                          _buildLabelValue("Service Type", serviceType),
                        ],
                      ),
                    ),
                    SizedBox(height: 80),
                  ],
                ),
              );
            }),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40.0, left: 70.0, right: 70.0),
              child: ElevatedButton(
                onPressed: isLoading ? null : _onConfirmPressed,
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
                  "Confirm Booking",
                  style: AppTextStyles.Boldtext
                      .copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
          if (isLoading)
            Positioned.fill(
              child: Container(
                color: AppTheme.secondaryColor.withOpacity(0.4),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.background,
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        SizedBox(
                          height: 40,
                          width: 40,
                          child: CircularProgressIndicator(
                            strokeWidth: 6,
                            color: AppTheme.button,
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(
                          "Confirming...",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.secondaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLabelValue(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: AppTextStyles.medium.copyWith(
                color: AppTheme.primaryColor,
              )),
          SizedBox(height: 4),
          Text(
            value.isNotEmpty ? value : "-",
            style: AppTextStyles.Boldtext.copyWith(
              fontSize: 16,
              color: AppTheme.greyText,
            ),
          ),
        ],
      ),
    );
  }
}

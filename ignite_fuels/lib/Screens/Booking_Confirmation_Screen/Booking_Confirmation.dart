import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Controllers/Booking_Confirmation.dart';
import '../../Controllers/Booking_Payment_Controller.dart';
import '../../Controllers/CS_CD_OC_WC_FD_CI_CW_Controller.dart';
import '../../Core/app_styles.dart';
import '../../Core/app_theme.dart';
import '../Categories/Done/Booking_Done_Screen.dart';
import '../Categories/Done/Location_Done_Screen.dart';

class BookingConfirmationScreen extends StatefulWidget {
  @override
  _BookingConfirmationScreenState createState() => _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState extends State<BookingConfirmationScreen> {
  final ServiceController serviceController = Get.find<ServiceController>();
  final CarInspectionController carInspectionController = Get.find<CarInspectionController>();
  final FuelDeliveryController fuelDeliveryController = Get.find<FuelDeliveryController>();
  final CarWashController carWashController = Get.find<CarWashController>();
  final BookingController bookingController = Get.find();
  final BookingConfirmationController confirmationController = Get.put(BookingConfirmationController());

  bool isLoading = false;

  void _onConfirmPressed() async {
    setState(() {
      isLoading = true;
    });

    final bool isFuelDelivery = fuelDeliveryController.fullName.value.isNotEmpty;
    final bool isCarInspection = carInspectionController.fullName.value.isNotEmpty;
    final bool isCarWash = carWashController.fullName.value.isNotEmpty;

    final fullName = isFuelDelivery
        ? fuelDeliveryController.fullName.value
        : isCarInspection
        ? carInspectionController.fullName.value
        : isCarWash
        ? carWashController.fullName.value
        : serviceController.fullName.value;

    final address = isFuelDelivery
        ? "${fuelDeliveryController.addressLine1.value} ${fuelDeliveryController.addressLine2.value}"
        : isCarInspection
        ? "${carInspectionController.addressLine1.value} ${carInspectionController.addressLine2.value}"
        : isCarWash
        ? "${carWashController.addressLine1.value} ${carWashController.addressLine2.value}"
        : "${serviceController.addressLine1.value} ${serviceController.addressLine2.value}";

    final city = isFuelDelivery
        ? fuelDeliveryController.city.value
        : isCarInspection
        ? carInspectionController.city.value
        : isCarWash
        ? carWashController.city.value
        : serviceController.city.value;

    final serviceTypes = isFuelDelivery
        ? fuelDeliveryController.selectedServices.toList()
        : isCarInspection
        ? carInspectionController.selectedServices.toList()
        : isCarWash
        ? carWashController.selectedServices.toList()
        : serviceController.selectedServices.toList();

    confirmationController.setConfirmationData(
      name: fullName,
      bookingDate: bookingController.selectedDate.value,
      bookingTime: bookingController.selectedTime.value,
      address: address,
      city: city,
      paymentMethod: bookingController.selectedPaymentMethod.value,
      serviceTypes: serviceTypes,
    );

    await Future.delayed(Duration(seconds: 5));

    setState(() {
      isLoading = false;
    });

    Get.to(() =>BookingDoneScreen(),
      transition: Transition.rightToLeft,
      duration: Duration(milliseconds: 500),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset('assets/images/w0.png', fit: BoxFit.cover),
          ),
          SafeArea(
            child: Obx(() {
              final bool isFuelDelivery = fuelDeliveryController.fullName.value.isNotEmpty;
              final bool isCarInspection = carInspectionController.fullName.value.isNotEmpty;
              final bool isCarWash = carWashController.fullName.value.isNotEmpty;

              final fullName = isFuelDelivery
                  ? fuelDeliveryController.fullName.value
                  : isCarInspection
                  ? carInspectionController.fullName.value
                  : isCarWash
                  ? carWashController.fullName.value
                  : serviceController.fullName.value;

              final address = isFuelDelivery
                  ? "${fuelDeliveryController.addressLine1.value} ${fuelDeliveryController.addressLine2.value}"
                  : isCarInspection
                  ? "${carInspectionController.addressLine1.value} ${carInspectionController.addressLine2.value}"
                  : isCarWash
                  ? "${carWashController.addressLine1.value} ${carWashController.addressLine2.value}"
                  : "${serviceController.addressLine1.value} ${serviceController.addressLine2.value}";

              final city = isFuelDelivery
                  ? fuelDeliveryController.city.value
                  : isCarInspection
                  ? carInspectionController.city.value
                  : isCarWash
                  ? carWashController.city.value
                  : serviceController.city.value;

              final serviceTypes = isFuelDelivery
                  ? fuelDeliveryController.selectedServices
                  : isCarInspection
                  ? carInspectionController.selectedServices
                  : isCarWash
                  ? carWashController.selectedServices
                  : serviceController.selectedServices;

              return SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(Icons.arrow_back, color: AppTheme.button),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              "Review Your Booking",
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

                    // Booking Info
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
                          _buildLabelValue("Booking Date", bookingController.selectedDate.value),
                          _buildLabelValue("Time", bookingController.selectedTime.value),
                          _buildLabelValue("Address", address),
                          _buildLabelValue("City", city),

                          if (isFuelDelivery) _buildLabelValue("Litres", fuelDeliveryController.litre.value),

                          if (isCarWash) _buildLabelValue("No. of Cars", carWashController.noOfCars.value),

                          _buildLabelValue("Payment Method", bookingController.selectedPaymentMethod.value),
                          _buildLabelValue("Service Type", serviceTypes.join("   ")),

                          if (isCarInspection) ...[
                            _buildLabelValue("Car Name", carInspectionController.carName.value),
                            _buildLabelValue("Model Year", carInspectionController.modelYear.value),
                            _buildLabelValue("Variant", carInspectionController.carName.value),
                          ],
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
                  style: AppTextStyles.Boldtext.copyWith(fontWeight: FontWeight.w700),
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
          Text(label, style: AppTextStyles.medium.copyWith(color: AppTheme.primaryColor)),
          SizedBox(height: 4),
          Text(
            value,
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

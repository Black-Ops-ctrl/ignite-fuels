import 'package:get/get.dart';
import 'DeliverNow_Booking&Payment_Controller.dart';
import 'ES_Booking&Payment_Controller.dart';
import 'ES_DN_Controller.dart';

class ESBookingConfirmationController extends GetxController {
  final ESBookingController bookingController = Get.find<ESBookingController>();
  final ESBookingPaymentController paymentController = Get.find<ESBookingPaymentController>();
  final DeliverNowBookingPaymentController deliverNowController = Get.find<DeliverNowBookingPaymentController>();

  RxList<Map<String, String>> bookingList = <Map<String, String>>[].obs;

  void addConfirmationToList() {
    final data = <String, String>{
      'Full Name': bookingController.fullName.value,
      'City': bookingController.city.value,
      'State': bookingController.state.value,
      'Address 1': bookingController.address1.value,
      'Address 2': bookingController.address2.value,
      'Service Type': bookingController.selectedServiceType.value,
      'Payment Method': paymentController.selectedPaymentMethod.value,
    };

    if (deliverNowController.selectedLitres.isNotEmpty) {
      data['Fuel Quantity (Litres)'] = deliverNowController.selectedLitres.value;
    }

    if (deliverNowController.selectedFuelType.isNotEmpty) {
      data['Fuel Type'] = deliverNowController.selectedFuelType.value;
    }

    bookingList.add(data); // ✅ Adds new booking data
  }

  void clearAllBookingControllers() {
    // Clear ES Booking fields
    bookingController.fullName.value = '';
    bookingController.city.value = '';
    bookingController.state.value = '';
    bookingController.address1.value = '';
    bookingController.address2.value = '';
    bookingController.selectedServiceType.value = '';

    // Clear Payment method
    paymentController.selectedPaymentMethod.value = '';

    // Clear fuel info
    deliverNowController.selectedLitres.value = '';
    deliverNowController.selectedFuelType.value = '';
  }
}

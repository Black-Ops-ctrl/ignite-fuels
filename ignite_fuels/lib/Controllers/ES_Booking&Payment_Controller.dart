import 'package:get/get.dart';

class ESBookingPaymentController extends GetxController {
  var selectedPaymentMethod = ''.obs;

  void setPaymentMethod(String method) {
    selectedPaymentMethod.value = method;
  }
}

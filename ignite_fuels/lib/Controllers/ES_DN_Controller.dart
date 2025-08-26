import 'package:get/get.dart';

class ESBookingController extends GetxController {
  var fullName = ''.obs;
  var city = ''.obs;
  var state = ''.obs;
  var address1 = ''.obs;
  var address2 = ''.obs;
  var selectedServiceType = ''.obs;

  void saveOrderDetails({
    required String fullName,
    required String city,
    required String state,
    required String address1,
    required String address2,
    required String selectedServiceType,
  }) {
    this.fullName.value = fullName;
    this.city.value = city;
    this.state.value = state;
    this.address1.value = address1;
    this.address2.value = address2;
    this.selectedServiceType.value = selectedServiceType;

  }
}

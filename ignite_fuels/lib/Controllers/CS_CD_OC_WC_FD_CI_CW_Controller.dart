import 'package:get/get.dart';

class ServiceController extends GetxController {
  var selectedServices = <String>[].obs;

  var fullName = ''.obs;
  var city = ''.obs;
  var state = ''.obs;
  var addressLine1 = ''.obs;
  var addressLine2 = ''.obs;

  void toggleService(String serviceName) {
    if (selectedServices.contains(serviceName)) {
      selectedServices.remove(serviceName);
    } else {
      selectedServices.add(serviceName);
    }
  }

  bool isSelected(String serviceName) {
    return selectedServices.contains(serviceName);
  }

  void saveBookingDetails({
    required String fullName,
    required String city,
    required String state,
    required String address1,
    required String address2,
  }) {
    this.fullName.value = fullName;
    this.city.value = city;
    this.state.value = state;
    this.addressLine1.value = address1;
    this.addressLine2.value = address2;
  }
  void selectOnly(String title) {
    selectedServices.clear();
    selectedServices.add(title);
  }

  void clearForm() {
    selectedServices.clear();
    fullName.value = '';
    city.value = '';
    state.value = '';
    addressLine1.value = '';
    addressLine2.value = '';
  }
}

// CarInspectionController extends BaseServiceController
class CarInspectionController extends ServiceController {
  var modelYear = ''.obs;
  var carName = ''.obs;

  void saveCarInspectionDetails({
    required String fullName,
    required String city,
    required String state,
    required String address1,
    required String address2,
    required String modelYear,
    required String carName,
  }) {
    saveBookingDetails(
      fullName: fullName,
      city: city,
      state: state,
      address1: address1,
      address2: address2,
    );
    this.modelYear.value = modelYear;
    this.carName.value = carName;
  }
  @override
  void clearForm() {
    super.clearForm();
    modelYear.value = '';
    carName.value = '';
  }
}

// CarWashController extends BaseServiceController
class CarWashController extends ServiceController {
  var noOfCars = ''.obs;

  void saveCarWashDetails({
    required String fullName,
    required String city,
    required String state,
    required String address1,
    required String address2,
    required String noOfCars,
  }) {
    saveBookingDetails(
      fullName: fullName,
      city: city,
      state: state,
      address1: address1,
      address2: address2,
    );
    this.noOfCars.value = noOfCars;
  }
  @override
  void clearForm() {
    super.clearForm();
    noOfCars.value = '';
  }
}

// FuelDeliveryController extends BaseServiceController
class FuelDeliveryController extends ServiceController {
  var litre = ''.obs;

  void saveFuelDeliveryDetails({
    required String fullName,
    required String city,
    required String state,
    required String address1,
    required String address2,
    required String litre,
  }) {
    saveBookingDetails(
      fullName: fullName,
      city: city,
      state: state,
      address1: address1,
      address2: address2,
    );
    this.litre.value = litre;
  }
  @override
  void clearForm() {
    super.clearForm();
    litre.value = '';
  }
}

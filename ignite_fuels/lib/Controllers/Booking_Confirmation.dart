import 'package:get/get.dart';

class Booking {
  final String name;
  final String bookingDate;
  final String bookingTime;
  final String address;
  final String city;
  final String paymentMethod;
  final List<String> serviceTypes;

  // Additional optional fields for extended controllers
  final String? modelYear;
  final String? carName;
  final String? noOfCars;
  final String? litre;

  Booking({
    required this.name,
    required this.bookingDate,
    required this.bookingTime,
    required this.address,
    required this.city,
    required this.paymentMethod,
    required this.serviceTypes,
    this.modelYear,
    this.carName,
    this.noOfCars,
    this.litre,
  });
}

class BookingConfirmationController extends GetxController {
  var bookings = <Booking>[].obs;

  var name = ''.obs;
  var bookingDate = ''.obs;
  var bookingTime = ''.obs;
  var address = ''.obs;
  var city = ''.obs;
  var paymentMethod = ''.obs;
  var serviceTypes = <String>[].obs;

  // New observables for extended fields
  var modelYear = ''.obs;
  var carName = ''.obs;
  var noOfCars = ''.obs;
  var litre = ''.obs;

  // Updated setConfirmationData to accept extended parameters
  void setConfirmationData({
    required String name,
    required String bookingDate,
    required String bookingTime,
    required String address,
    required String city,
    required String paymentMethod,
    required List<String> serviceTypes,
    String? modelYear,
    String? carName,
    String? noOfCars,
    String? litre,
  }) {
    bookings.add(
      Booking(
        name: name,
        bookingDate: bookingDate,
        bookingTime: bookingTime,
        address: address,
        city: city,
        paymentMethod: paymentMethod,
        serviceTypes: serviceTypes,
        modelYear: modelYear,
        carName: carName,
        noOfCars: noOfCars,
        litre: litre,
      ),
    );

    // Update observables
    this.name.value = name;
    this.bookingDate.value = bookingDate;
    this.bookingTime.value = bookingTime;
    this.address.value = address;
    this.city.value = city;
    this.paymentMethod.value = paymentMethod;
    this.serviceTypes.assignAll(serviceTypes);

    this.modelYear.value = modelYear ?? '';
    this.carName.value = carName ?? '';
    this.noOfCars.value = noOfCars ?? '';
    this.litre.value = litre ?? '';
  }

  void clearData() {
    bookings.clear();

    name.value = '';
    bookingDate.value = '';
    bookingTime.value = '';
    address.value = '';
    city.value = '';
    paymentMethod.value = '';
    serviceTypes.clear();

    modelYear.value = '';
    carName.value = '';
    noOfCars.value = '';
    litre.value = '';
  }

  void deleteBooking(int index) {
    if (index >= 0 && index < bookings.length) {
      bookings.removeAt(index);
    }
  }
}

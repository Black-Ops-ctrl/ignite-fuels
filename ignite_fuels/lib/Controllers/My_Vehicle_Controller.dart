import 'package:get/get.dart';

class MyVehicleController extends GetxController {
  var vehicles = <Map<String, String>>[].obs;

  void addVehicle(String name, String brand, String regNo, String phone) {
    vehicles.add({
      'name': name,
      'brand': brand,
      'regNo': regNo,
      'phone': phone,
    });
  }

  void deleteVehicle(int index) {
    vehicles.removeAt(index);
  }
}

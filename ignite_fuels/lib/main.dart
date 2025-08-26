import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Controllers/DeliverNow_Booking&Payment_Controller.dart';
import 'package:ignite_fuels/Controllers/ES_Booking&Payment_Controller.dart';
import 'package:ignite_fuels/Controllers/ES_DN_Booking_Confirmation.dart';
import 'package:ignite_fuels/Controllers/ES_DN_Controller.dart';
import 'package:ignite_fuels/Controllers/My_Vehicle_Controller.dart';
import 'package:ignite_fuels/Screens/Splash_Screen/Splash_Screen.dart';
import 'Controllers/Booking_Confirmation.dart';
import 'Controllers/CS_CD_OC_WC_FD_CI_CW_Controller.dart';
import 'Controllers/Drawer_Controller.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,);
  Get.put(ESBookingPaymentController());
  Get.put(ESBookingController());
  Get.put(DeliverNowBookingPaymentController());
  Get.put(ESBookingConfirmationController());
  Get.put(CarWashController());
  Get.put(ServiceController());
  Get.put(FuelDeliveryController());
  Get.put(BookingConfirmationController());
  Get.put(CarInspectionController());
  Get.put(MyVehicleController());
  Get.put(DrawerControllerX());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (_, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Ignite Fuels',
          home: SplashScreen(),
        );
      },
    );
  }
}



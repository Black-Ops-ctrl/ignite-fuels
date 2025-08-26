import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Controllers/Splash_Screen_Controller.dart';

class SplashScreen extends StatelessWidget {
  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Obx(() {
        return Center(
          child: AnimatedOpacity(
            opacity: controller.showElements.value ? 1 : 0,
            duration: Duration(seconds: 3),
            child: Image.asset(
              'assets/images/logo.png',
              width: 280,
            ),
          ),
        );
      }),
    );
  }
}

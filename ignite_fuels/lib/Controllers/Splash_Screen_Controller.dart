import 'package:get/get.dart';
import 'package:ignite_fuels/Authentication/Auth_Sign_In.dart';
import 'dart:async';
class SplashController extends GetxController with GetSingleTickerProviderStateMixin {
  var showElements = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Delay to show the animation
    Future.delayed(Duration(milliseconds: 1000), () {
      showElements.value = true;
    });

    Future.delayed(Duration(seconds: 4), () {
      Get.off(() => SignInScreen(),
        transition: Transition.rightToLeft,
        duration: Duration(milliseconds: 500),
      );
    });
  }
}

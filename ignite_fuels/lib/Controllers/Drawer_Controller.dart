import 'package:get/get.dart';

import 'package:get/get.dart';

class DrawerControllerX extends GetxController {
  var userName = ''.obs;
  var userEmail = ''.obs;
  var userPhotoUrl = ''.obs;

  void setUserInfo(String name, String email, String photoUrl) {
    userName.value = name;
    userEmail.value = email;
    userPhotoUrl.value = photoUrl;
  }

  var isDrawerOpen = false.obs;

  void toggleDrawer() => isDrawerOpen.value = true;
  void closeDrawer() => isDrawerOpen.value = false;
}

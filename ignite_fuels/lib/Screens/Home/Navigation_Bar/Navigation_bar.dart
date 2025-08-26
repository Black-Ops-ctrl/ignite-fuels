/*import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Screens/Home/Home_Screen.dart';
import '../../../Core/app_theme.dart';

class NavigationController extends GetxController {
  var selectedIndex = 0.obs;
}

class NavigationBarScreen extends StatefulWidget {
  const NavigationBarScreen({super.key});

  @override
  State<NavigationBarScreen> createState() => _NavigationBarScreenState();
}

class _NavigationBarScreenState extends State<NavigationBarScreen> {
  final NavigationController navController = Get.put(NavigationController());


  static final List<Widget> bottomPages = <Widget>[
    HomeScreen(),
    Center(child: Text('Vehicles')),
    Center(child: Text('Wallet')),
    Center(child: Text('booking')),
    Center(child: Text('Profile')),
  ];

  void changeIndex(int index) {
    navController.selectedIndex.value = index;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Obx(
              () => BottomNavigationBar(
            currentIndex: navController.selectedIndex.value,
            onTap: (index) => changeIndex(index),
            selectedItemColor: AppTheme.primaryColor,
            unselectedItemColor: AppTheme.greyText,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                icon: Obx(() => Icon(navController.selectedIndex.value == 0
                    ? Icons.home
                    : Icons.home_outlined)),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Obx(() => Icon(navController.selectedIndex.value == 1
                    ? Icons.directions_car_filled
                    : Icons.directions_car_outlined)),
                label: 'Vehicles',
              ),
              BottomNavigationBarItem(
                icon: Obx(() => Icon(navController.selectedIndex.value == 2
                    ? Icons.account_balance_wallet
                    : Icons.account_balance_wallet_outlined)),
                label: 'Wallet',
              ),
              BottomNavigationBarItem(
                icon: Obx(() => Icon(navController.selectedIndex.value == 3
                    ? Icons.calendar_today_outlined
                    : Icons.calendar_today)),
                label: 'Booking',
              ),
              BottomNavigationBarItem(
                icon: Obx(() => Icon(navController.selectedIndex.value == 4
                    ? Icons.person
                    : Icons.person_outline)),
                label: 'Profile',
              ),
            ],
          )),
      body: Obx(
            () => SizedBox(
          height: Get.height,
          width: Get.width,
          child: bottomPages[navController.selectedIndex.value],
        ),
      ),
    );
  }
}*/

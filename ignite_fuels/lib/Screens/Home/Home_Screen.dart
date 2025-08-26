import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignite_fuels/Screens/Home/Appbar/App_bar.dart';
import 'package:ignite_fuels/Screens/Home/Digital_Wallet/Digital_Wallet.dart';
import 'package:ignite_fuels/Screens/Home/My_Bookings/My_Booking.dart';
import 'package:ignite_fuels/Screens/Home/Profile/Profile.dart';
import 'package:ignite_fuels/Screens/Home/Slider/Image_Slider.dart';
import 'package:ignite_fuels/Screens/Home/Services/Service_Tiles.dart';
import 'package:ignite_fuels/Screens/Home/Vehicle/My_Vehicle.dart';
import 'package:ignite_fuels/Screens/Home/Vehicle_Section/vehicle_section.dart';
import '../../Controllers/Drawer_Controller.dart';
import '../../Core/app_theme.dart';
import '../Categories/Categories.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  var selectedIndex = 0.obs;
  late TabController _tabController;

  final List<Widget> bottomPages = <Widget>[
    // Home tab
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomAppBar(),
        ImageSlider(),

        // ⚡ Fix for keyboard overflow around search bar
        Expanded(
          child: SingleChildScrollView(
            reverse: true, // scroll content when keyboard appears
            child: Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQueryData.fromWindow(WidgetsBinding.instance.window)
                      .viewInsets
                      .bottom),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  // Example search bar
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "Search",
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                  ),

                  ServiceTiles(),
                  const SizedBox(height: 10),
                  VehicleSection(),
                ],
              ),
            ),
          ),
        ),
      ],
    ),

    VehicleScreen(),
    DigitalWalletScreen(),
    MyBookingScreen(),
    ProfileScreen(),
  ];

  final List<IconData> icons = [
    Icons.home,
    Icons.directions_car,
    Icons.account_balance_wallet,
    Icons.calendar_today,
    Icons.person,
  ];

  final List<String> labels = [
    "Home",
    "Vehicle",
    "Wallet",
    "Booking",
    "Profile",
  ];

  @override
  void initState() {
    super.initState();
    Get.put(DrawerControllerX());
    _tabController = TabController(length: bottomPages.length, vsync: this);
    _tabController.addListener(() {
      selectedIndex.value = _tabController.index;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void changeIndex(int index) {
    selectedIndex.value = index;
    _tabController.animateTo(index);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.offAllNamed('/sign-in');
        return false;
      },
      child: Scaffold(
        backgroundColor: AppTheme.background,
        body: Stack(
          children: [
            TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: bottomPages,
            ),
            Obx(() {
              final isOpen = Get.find<DrawerControllerX>().isDrawerOpen.value;
              return isOpen
                  ? GestureDetector(
                onTap: () => Get.find<DrawerControllerX>().closeDrawer(),
                child: Stack(
                  children: [
                    Container(color: Colors.black.withOpacity(0.3)),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.6,
                        height: double.infinity,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage("assets/images/w0.png"),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: CategoryDrawer(),
                      ),
                    ),
                  ],
                ),
              )
                  : const SizedBox.shrink();
            }),
          ],
        ),
        bottomNavigationBar: Obx(() => Padding(
          padding: const EdgeInsets.only(bottom: 8.0, left: 15.0, right: 15.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Container(
              height: 50.h,
              decoration: BoxDecoration(
                color: AppTheme.secondaryColor,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.secondaryColor.withOpacity(0.1),
                    spreadRadius: 10,
                    blurRadius: 7,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TabBar(
                controller: _tabController,
                dividerHeight: 0,
                indicator: BoxDecoration(
                  color: AppTheme.button.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(50),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                unselectedLabelColor: AppTheme.primaryColor,
                labelColor: AppTheme.button,
                indicatorPadding: const EdgeInsets.symmetric(horizontal: 1, vertical: 6),
                labelPadding: const EdgeInsets.symmetric(horizontal: 3),
                tabs: List.generate(5, (index) {
                  return Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          icons[index],
                          size: 20,
                          color: selectedIndex.value == index
                              ? AppTheme.button
                              : AppTheme.greyText,
                        ),
                        const SizedBox(width: 2),
                        if (selectedIndex.value == index)
                          Flexible(
                            child: FittedBox(
                              child: Text(
                                labels[index],
                                style: const TextStyle(fontSize: 11),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ),
        )),
      ),
    );
  }
}

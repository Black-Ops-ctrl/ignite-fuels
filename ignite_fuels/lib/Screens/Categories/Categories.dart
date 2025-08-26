import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ignite_fuels/Authentication/Auth_Sign_In.dart';
import 'package:ignite_fuels/Screens/Categories/About/About.dart';
import 'package:ignite_fuels/Screens/Categories/Order_History/Order_HIstory.dart';
import 'package:ignite_fuels/Screens/Home/Digital_Wallet/Digital_Wallet.dart';
import 'package:ignite_fuels/Screens/Categories/Feedback/feedback.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:animate_do/animate_do.dart';

import '../../Controllers/Drawer_Controller.dart';
import '../../Core/app_theme.dart';

class CategoryDrawer extends StatelessWidget {
  final DrawerControllerX controller = Get.find<DrawerControllerX>();

  @override
  Widget build(BuildContext context) {
    final drawerWidth = MediaQuery.of(context).size.width * 0.6;
    final user = FirebaseAuth.instance.currentUser;

    String displayName = user?.displayName ?? "User Profile";
    String email = user?.email ?? "No Email";
    ImageProvider<Object> profileImage;

    if (user?.photoURL != null) {
      profileImage = NetworkImage(user!.photoURL!);
    } else {
      profileImage = const AssetImage("assets/images/profile.png");
    }

    return Obx(() {
      return Stack(
        children: [
          AnimatedOpacity(
            duration: Duration(milliseconds: 300),
            opacity: controller.isDrawerOpen.value ? 1.0 : 0.0,
            child: controller.isDrawerOpen.value
                ? GestureDetector(
              onTap: () => controller.closeDrawer(),
              child: Container(
                color: AppTheme.secondaryColor.withOpacity(0.7),
              ),
            )
                : SizedBox.shrink(),
          ),

          // Drawer
          AnimatedPositioned(
            duration: Duration(milliseconds: 500),
            top: 0,
            bottom: 0,
            left: controller.isDrawerOpen.value ? 0 : -drawerWidth,
            width: drawerWidth,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {},
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/w0.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      ListTile(
                        leading: CircleAvatar(
                          radius: 30,
                          backgroundColor: AppTheme.primaryColor.withOpacity(0.2),
                          backgroundImage: profileImage,
                        ),
                        title: Text(
                          displayName,
                          style: TextStyle(color: AppTheme.button),
                        ),
                        subtitle: Text(
                          email,
                          style: TextStyle(color: AppTheme.primaryColor),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          softWrap: false,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Divider(color: AppTheme.primaryColor),
                      const SizedBox(height: 10),

                      _buildDrawerItem(Icons.book_online, 'Order History', 0),
                      _buildDrawerItem(Icons.wallet, 'My Wallet', 1),
                      _buildDrawerItem(Icons.feedback, 'Feedback', 2),
                      _buildDrawerItem(Icons.info_outline, 'About', 3),
                      _buildDrawerItem(Icons.logout, 'Logout', 4),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildDrawerItem(IconData icon, String title, int index) {
    return SlideInLeft(
      duration: Duration(milliseconds: 300 + (index * 120)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Opacity(
          opacity: 0.95,
          child: ListTile(
            leading: Icon(icon, color: AppTheme.button),
            title: Text(
              title,
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            onTap: () {
              controller.closeDrawer();
              switch (title) {
                case 'Order History':
                  Get.to(() => OrderHistoryScreen(),
                      transition: Transition.cupertino,
                      duration: Duration(milliseconds: 500));
                  break;
                case 'My Wallet':
                  Get.to(() => DigitalWalletScreen(),
                      transition: Transition.cupertino,
                      duration: Duration(milliseconds: 500));
                  break;
                case 'Feedback':
                  Get.to(() => FeedbackScreen(),
                      transition: Transition.cupertino,
                      duration: Duration(milliseconds: 500));
                  break;
                case 'About':
                  Get.to(() => AboutScreen(),
                      transition: Transition.cupertino,
                      duration: Duration(milliseconds: 500));
                  break;
                case 'Logout':
                  FirebaseAuth.instance.signOut();
                  Get.offAll(() => SignInScreen(),
                      transition: Transition.cupertino,
                      duration: Duration(milliseconds: 500));
                  break;
              }
            },
          ),
        ),
      ),
    );
  }
}

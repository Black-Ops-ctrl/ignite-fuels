import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../Controllers/Drawer_Controller.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';
import '../../../controllers/home_controller.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppTheme.background,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: IconButton(
          iconSize: 40,
          icon: const Icon(
            Icons.menu,
            color: AppTheme.button,
            size: 25,
          ),
          onPressed: () {
            Get.find<DrawerControllerX>().toggleDrawer();
            },
        ),
      ),
      title: Obx(() => Text.rich(
        TextSpan(
          text: "Welcome ",
          style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor),
          children: [
            TextSpan(
              text: controller.username.value,
              style: AppTextStyles.medium1.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
        ),
          ],
        ),
      )
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

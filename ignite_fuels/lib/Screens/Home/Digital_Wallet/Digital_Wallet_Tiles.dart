import 'package:flutter/material.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

class WalletTile extends StatelessWidget {
  final String iconPath;
  final String text;

  WalletTile({required this.iconPath, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF0BEFB7).withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            iconPath,
            width: 35,
            height: 35,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 5),
          Text(
            text,
            textAlign: TextAlign.center,
            style: AppTextStyles.small.copyWith(
              color: AppTheme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

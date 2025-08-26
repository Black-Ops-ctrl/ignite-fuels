import 'package:flutter/material.dart';
import '../../../Core/app_styles.dart';
import '../../../Core/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/w2.png',
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Back button and title
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          color: AppTheme.button,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Center(
                          child: Text(
                            'About',
                            style: AppTextStyles.medium1.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 32),
                    ],
                  ),

                  const SizedBox(height: 10),

                  /// Logo
                  Center(
                    child: Image.asset(
                      'assets/images/app_logo1.png',
                      fit: BoxFit.contain,
                      height: 180,
                      width: 280,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Description Text
                  Expanded(
                    child: SingleChildScrollView(
                      child: Text(
                        'The Ignite Fuels App Allows Users To Conveniently Order Gasoline Or Diesel To Their Location, Saving Time. '
                            'It Offers Flexible Payment Options, Delivery Tracking, And Is Expanding To Include Additional Services Like '
                            'Car Washes And Tire Changes, Benefiting Both Consumers And Fuel Providers By Streamlining Operations '
                            'And Expanding Market Reach.',
                        style: AppTextStyles.medium1.copyWith(
                          color: AppTheme.primaryColor,
                          fontSize: 16,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

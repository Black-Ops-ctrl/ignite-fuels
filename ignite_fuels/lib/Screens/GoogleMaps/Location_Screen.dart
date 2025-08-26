import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:ignite_fuels/Screens/Home/Home_Screen.dart';
import '../../Controllers/CS_CD_OC_WC_FD_CI_CW_Controller.dart';
import '../../Core/app_styles.dart';
import '../../Core/app_theme.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({Key? key}) : super(key: key);

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  late Completer<GoogleMapController> _mapController;
  LatLng? _currentPosition;
  StreamSubscription<Position>? _positionStream;

  @override
  void initState() {
    super.initState();
    _mapController = Completer();
    _initLocation();
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    super.dispose();
  }

  Future<void> _initLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar("Location Disabled", "Please enable GPS on your device.");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar("Permission Denied", "Location permission is required.");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar(
          "Permission Denied Permanently",
          "Please enable location permission from settings.",
          mainButton: TextButton(
            onPressed: () {
              Geolocator.openAppSettings();
            },
            child: const Text("Open Settings"),
          ),
        );
        return;
      }

      _positionStream = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10,
        ),
      ).listen((Position position) async {
        setState(() {
          _currentPosition = LatLng(position.latitude, position.longitude);
        });

        final controller = await _mapController.future;
        controller.animateCamera(CameraUpdate.newLatLng(_currentPosition!));
      });
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch location: $e");
    }
  }

  Future<bool> _onWillPop() async {
    final serviceController = Get.find<ServiceController>();
    final carWashController = Get.find<CarWashController>();
    final fuelDeliveryController = Get.find<FuelDeliveryController>();
    final carInspectionController = Get.find<CarInspectionController>();

    serviceController.clearForm();
    carWashController.clearForm();
    fuelDeliveryController.clearForm();
    carInspectionController.clearForm();

    Get.offAll(
          () => HomeScreen(),
      transition: Transition.rightToLeft,
      duration: const Duration(milliseconds: 500),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/w0.png',
                fit: BoxFit.cover,
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  Text(
                    "YOUR RIDER IS ON THE WAY.",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.medium1.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        color: AppTheme.primaryColor.withOpacity(0.9),
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: _currentPosition == null
                          ? const Center(child: CircularProgressIndicator())
                          : GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: _currentPosition!,
                          zoom: 16,
                        ),
                        myLocationEnabled: true,
                        myLocationButtonEnabled: true,
                        onMapCreated: (controller) {
                          if (!_mapController.isCompleted) {
                            _mapController.complete(controller);
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Get.snackbar(
                                "Sorry for trouble",
                                "This option is currently unavailable.\nWe will add it soon.",
                                snackPosition: SnackPosition.TOP,
                                backgroundColor: AppTheme.background,
                                colorText: AppTheme.primaryColor,
                                borderRadius: 12.0,
                                margin: const EdgeInsets.all(12.0),
                                duration: const Duration(seconds: 4),
                                animationDuration: const Duration(milliseconds: 300),
                                borderWidth: 2.0,
                                borderColor: AppTheme.primaryColor,
                              );
                            },
                            icon: const Icon(Icons.call, color: AppTheme.secondaryColor),
                            label: const Text("Call Rider"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.button,
                              foregroundColor: AppTheme.secondaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              final serviceController = Get.find<ServiceController>();
                              final carWashController = Get.find<CarWashController>();
                              final fuelDeliveryController = Get.find<FuelDeliveryController>();
                              final carInspectionController = Get.find<CarInspectionController>();

                              serviceController.clearForm();
                              carWashController.clearForm();
                              fuelDeliveryController.clearForm();
                              carInspectionController.clearForm();

                              Get.offAll(
                                    () => HomeScreen(),
                                transition: Transition.rightToLeft,
                                duration: const Duration(milliseconds: 500),
                              );
                            },
                            icon: const Icon(Icons.home, color: AppTheme.secondaryColor),
                            label: const Text("Back To Home"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.button,
                              foregroundColor: AppTheme.secondaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:parksafe/data/parking_repository.dart';
import '../data/parking_data.dart';
import '../models/parking.dart';
import 'package:geolocator/geolocator.dart';

class AddParkingScreen extends StatefulWidget {
  const AddParkingScreen({super.key});

  @override
  State<AddParkingScreen> createState() => _AddParkingScreenState();
}

class _AddParkingScreenState extends State<AddParkingScreen> {
  final MapController _mapController = MapController();
  double? selectedLatitude;
  double? selectedLongitude;
  final locationController = TextEditingController();
  final slotsController = TextEditingController();
  final priceController = TextEditingController();
  LatLng? selectedPoint;

  Future<void> getCurrentLocation() async {
  bool serviceEnabled;
  LocationPermission permission;

  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) return;

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) return;
  }

  Position position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );

  setState(() {
    selectedPoint = LatLng(position.latitude, position.longitude);
    selectedLatitude = position.latitude;
    selectedLongitude = position.longitude;
  });
}

void recenterMap() async {
  Position position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );

  setState(() {
    selectedPoint = LatLng(position.latitude, position.longitude);
    selectedLatitude = position.latitude;
    selectedLongitude = position.longitude;
  });

  _mapController.move(
    LatLng(position.latitude, position.longitude),
    15,
  );
}

  @override
  void initState() {
    super.initState();
    getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 54, 244, 181),
      appBar: AppBar(title: const Text('Add Parking'),backgroundColor: const Color.fromARGB(255, 54, 244, 181),),
      floatingActionButton: FloatingActionButton(
        onPressed: recenterMap,
        backgroundColor: const Color.fromARGB(255, 10, 176, 82),
        child: const Icon(Icons.my_location),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 350,
              child: selectedPoint == null
                  ? const Center(child: CircularProgressIndicator())
                  : FlutterMap(
                      mapController: _mapController,
                      options: MapOptions(
                        initialCenter: selectedPoint!,
                        initialZoom: 13,
                        onTap: (_, point) {
                          setState(() {
                            selectedPoint = point;
                            selectedLatitude = point.latitude;
                            selectedLongitude = point.longitude;
                          });
                        },
                      ),
                      children: [
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'com.example.parksafe',
                        ),
                        MarkerLayer(
                          markers: [
                            Marker(
                              point: selectedPoint!,
                              width: 40,
                              height: 40,
                              child: const Icon(
                                Icons.my_location,
                                color: Colors.red,
                                size: 40,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(controller: slotsController, decoration: const InputDecoration(labelText: 'Slots'),),
                  TextField(controller: priceController, decoration: const InputDecoration(labelText: 'Price Per Hour'), keyboardType: TextInputType.number),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 10, 176, 82),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Save'),
                    onPressed: () async {
                      if (selectedLatitude == null || selectedLongitude == null) {
                        Get.snackbar("Error", "Please tap on map to select location");
                        return;
                      }

                      await ParkingRepository().registerParking(
                        latitude: selectedLatitude!,
                        longitude: selectedLongitude!,
                        slot: slotsController.text,
                        price: double.parse(priceController.text),
                      );

                      Get.back();
                      Get.snackbar("Success", "Parking Registered Successfully");
                    }
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:parksafe/data/parking_repository.dart';
import 'package:geolocator/geolocator.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {

  Position? currentPosition;
  final MapController _mapController = MapController();

  Future<void> getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    bool _isFirstLocation = true;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return;
      }
    }

    Geolocator.getPositionStream().listen((Position position) {
    currentPosition = position;

    setState(() {});

    if (_isFirstLocation) {
        _mapController.move(
          LatLng(position.latitude, position.longitude),
          13,
        );
        _isFirstLocation = false;
      }
    });
  }

  void recenterMap() {
  if (currentPosition != null) {
    _mapController.move(
      LatLng(
        currentPosition!.latitude,
        currentPosition!.longitude,
      ),
      15,
    );
  }
}

  @override
  void initState() {
    super.initState();
    getUserLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tap Parking to Book'),backgroundColor: Color.fromARGB(255, 54, 244, 181),),
      floatingActionButton: FloatingActionButton(
      onPressed: recenterMap,
      backgroundColor: const Color.fromARGB(255, 10, 176, 82),
      child: const Icon(Icons.my_location),
    ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: LatLng(23.7806, 90.4165),
              initialZoom: 13,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.parksafe',
              ),
              StreamBuilder(
                stream: ParkingRepository().getAllParkings(),
                builder: (context, snapshot) {

                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final docs = snapshot.data!.docs;

                  return MarkerLayer(
                    markers: docs.map((doc) {

                      final data = doc.data() as Map<String, dynamic>;

                      return Marker(
                        width: 40,
                        height: 40,
                        point: LatLng(
                          data['latitude'],
                          data['longitude'],
                        ),
                        child: GestureDetector(
                          onTap: () {
                            final currentUser = FirebaseAuth.instance.currentUser;

                            // Prevent owner booking own parking
                            if (data['ownerId'] == currentUser!.uid) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("You can't book your own parking")),
                              );
                              return;
                            }

                            showModalBottomSheet(
                              context: context,
                              builder: (_) {
                                return Container(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "Slot: ${data['slot']}",
                                        style: const TextStyle(
                                            fontSize: 18, fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(height: 10),

                                      Text("Price: ৳${data['price']}"),

                                      const SizedBox(height: 15),

                                      ElevatedButton(
                                        onPressed: data['isBooked']
                                            ? null
                                            : () async {
                                                await ParkingRepository().bookParking(doc.id);
                                                Navigator.pop(context);
                                              },
                                        child: Text(
                                          data['isBooked']
                                              ? "Already Booked"
                                              : "Book Now",
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: Icon(
                            Icons.location_pin,
                            size: 40,
                            color: data['isBooked']
                                ? Colors.red   //booked
                                : Colors.green, //available
                          ),
                        ),
                      );

                    }).toList(),
                  );
                },
              ),
              if (currentPosition != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      width: 40,
                      height: 40,
                      point: LatLng(
                        currentPosition!.latitude,
                        currentPosition!.longitude,
                      ),
                      child: const Icon(
                        Icons.my_location,
                        size: 40,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parksafe/data/repositories.authentication/authentication_repository.dart';
import 'package:parksafe/screens/my_booked_parking_screen.dart';
import 'package:parksafe/screens/my_registered_parking_screen.dart';
import 'add_parking_screen.dart';
import 'map_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 54, 244, 181),

      appBar: AppBar(
        title: const Text(
          'ParkSafe',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 54, 244, 181),
      ),

      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [

              // Header
              Container(
                width: double.infinity,
                height: 170,
                padding: const EdgeInsets.only(left: 20, bottom: 20),
                color: const Color.fromARGB(255, 54, 244, 181),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Image.asset(
                      'assets/images/parksafelogo.png',
                      height: 60,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "ParkSafe",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              

              ListTile(
                leading: const Icon(Icons.local_parking),
                title: const Text("My Registered Parking"),
                onTap: () {
                  Get.to(() => const MyRegisteredParkingScreen());
                },
              ),

              ListTile(
                leading: const Icon(Icons.bookmark),
                title: const Text("My Booked Parkings"),
                onTap: () {
                  Get.to(() => const MyBookedParkingScreen());
                },
              ),

              const Spacer(),

              // Logout Button
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  "Logout",
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () async {
                  Get.back();
                  await AuthenticationRepository.instance.logout();
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      body: Stack(
        children: [

          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/hmbg4.png',
              fit: BoxFit.cover,
              color: Colors.white.withOpacity(0.15),
              colorBlendMode: BlendMode.modulate,
            ),
          ),

          SafeArea(
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const SizedBox(height: 30),

                  // Center Section (Logo + Text)
                  Column(
                    children: [

                      Image.asset(
                        'assets/images/parksafe.png',
                        height: MediaQuery.of(context).size.height * 0.35,
                      ),

                      //const SizedBox(height: 10),

                      Text(
                        "Park Your Car With Us",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: MediaQuery.of(context).size.width * 0.06,
                          color: const Color.fromARGB(255, 1, 98, 30),
                        ),
                      ),
                      const SizedBox(height: 10),

                      Text(
                        "Safe and Secure",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: MediaQuery.of(context).size.width * 0.05,
                          color: const Color.fromARGB(255, 2, 10, 162),
                        ),
                      ),
                    ],
                  ),

                  // Bottom Buttons
                  Column(
                    children: [

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 10, 176, 82),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 14),
                        ),
                        child: const Text('Register Parking'),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const AddParkingScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 10, 176, 82),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 14),
                        ),
                        child: const Text('Find Parking'),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MapScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 40),
                    ],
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

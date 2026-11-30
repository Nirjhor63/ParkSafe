import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:parksafe/data/parking_repository.dart';

class MyRegisteredParkingScreen extends StatelessWidget {
  const MyRegisteredParkingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Registered Parking"),backgroundColor: Color.fromARGB(255, 54, 244, 181),),
      body: StreamBuilder(
        stream: ParkingRepository().myRegisteredParkings(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("No registered parking"));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {

              final data = docs[index].data() as Map<String, dynamic>;
              final bool isBooked = data['isBooked'] ?? false;
              final Timestamp? timestamp = data['bookingStart'];
              final String? bookedBy = data['bookedBy'];
              DateTime? startTime = timestamp?.toDate();

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text("Slot: ${data['slot']}"),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (bookedBy != null)
                        FutureBuilder<DocumentSnapshot>(
                          future: FirebaseFirestore.instance
                              .collection('Users')
                              .doc(bookedBy)
                              .get(),
                          builder: (context, snapshot) {

                            if (!snapshot.hasData) {
                              return const Text("Loading...");
                            }

                            final userData =
                                snapshot.data!.data() as Map<String, dynamic>?;

                            final phone = userData?['PhoneNumber'] ?? "No phone";

                            return GestureDetector(
                              onTap: () async {
                                await Clipboard.setData(ClipboardData(text: phone));

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Phone number copied"),
                                    duration: Duration(seconds: 1),
                                  ),
                                );
                              },
                              child: Row(
                                children: [
                                  const Icon(Icons.phone, size: 18),
                                  const SizedBox(width: 5),
                                  Text(
                                    phone,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                      color: Colors.blue,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  const Icon(Icons.copy, size: 16, color: Colors.grey),
                                ],
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 5),

                      Text("Price: ৳${data['price']}"),

                      if (isBooked && startTime != null) ...[

                        const SizedBox(height: 5),

                        StreamBuilder(
                          stream: Stream.periodic(const Duration(seconds: 1)),
                          builder: (context, snapshot) {

                            final difference =
                                DateTime.now().difference(startTime);

                            final hours = difference.inHours;
                            final minutes = difference.inMinutes % 60;
                            final seconds = difference.inSeconds % 60;

                            String twoDigits(int n) =>
                                n.toString().padLeft(2, '0');

                            final formatted =
                                "${twoDigits(hours)}:"
                                "${twoDigits(minutes)}:"
                                "${twoDigits(seconds)}";

                            return Text(
                              "Booked For: $formatted",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 5),
                        
                      ],

                      if (!isBooked)
                        const Padding(
                          padding: EdgeInsets.only(top: 5),
                          child: Text(
                            "Available",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await ParkingRepository()
                          .deleteParking(docs[index].id);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
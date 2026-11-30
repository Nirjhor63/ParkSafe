import 'package:flutter/material.dart';
import 'package:parksafe/data/parking_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';

class MyBookedParkingScreen extends StatelessWidget {
  const MyBookedParkingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Booked Parkings"),backgroundColor: Color.fromARGB(255, 54, 244, 181),),
      body: StreamBuilder(
        stream: ParkingRepository().myBookedParkings(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("No booked parking"));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {

              final data = docs[index].data() as Map<String, dynamic>;
              final startTime = (data['bookingStart'] as Timestamp).toDate();


              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text("Slot: ${data['slot']}"),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      ///OWNER PHONE FETCH
                      FutureBuilder<DocumentSnapshot>(
                        future: FirebaseFirestore.instance
                            .collection('Users') // must match Firestore EXACTLY
                            .doc(data['ownerId'])
                            .get(),
                        builder: (context, userSnapshot) {

                          if (!userSnapshot.hasData) {
                            return const Text("Loading phone...");
                          }

                          final userData =
                              userSnapshot.data!.data() as Map<String, dynamic>?;

                          final phone =
                              userData?['PhoneNumber'] ?? "No phone";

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

                      const SizedBox(height: 5),

                      ///TIMER
                      StreamBuilder(
                        stream: Stream.periodic(const Duration(seconds: 1)),
                        builder: (context, snapshot) {

                          final startTime =
                              (data['bookingStart'] as Timestamp).toDate();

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
                            formatted,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.cancel, color: Colors.orange),
                    onPressed: () async {
                      await ParkingRepository()
                          .cancelBooking(docs[index].id);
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
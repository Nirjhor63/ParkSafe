import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ParkingRepository {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  /// Register Parking
  Future<void> registerParking({
    required double latitude,
    required double longitude,
    required String slot,
    required double price,
  }) async {
    await _db.collection('parkings').add({
      "ownerId": _auth.currentUser!.uid,
      "latitude": latitude,
      "longitude": longitude,
      "slot": slot,
      "price": price,
      "isBooked": false,
      "bookedBy": null,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  /// Book Parking
  Future<void> bookParking(String parkingId) async {
  final now = DateTime.now();

  await _db.collection('parkings').doc(parkingId).update({
    "isBooked": true,
    "bookedBy": _auth.currentUser!.uid,
    "bookingStart": now,
  });
}

  /// Cancel Booking
  Future<void> cancelBooking(String parkingId) async {
    await _db.collection('parkings').doc(parkingId).update({
      "isBooked": false,
      "bookedBy": null,
    });
  }

  /// Delete Registered Parking
  Future<void> deleteParking(String parkingId) async {
    await _db.collection('parkings').doc(parkingId).delete();
  }

  /// Get All Parkings
  Stream<QuerySnapshot> getAllParkings() {
    return _db.collection('parkings').snapshots();
  }

  /// My Registered Parkings
  Stream<QuerySnapshot> myRegisteredParkings() {
    return _db
        .collection('parkings')
        .where('ownerId', isEqualTo: _auth.currentUser!.uid)
        .snapshots();
  }

  /// My Booked Parkings
  Stream<QuerySnapshot> myBookedParkings() {
    return _db
        .collection('parkings')
        .where('bookedBy', isEqualTo: _auth.currentUser!.uid)
        .snapshots();
  }
}
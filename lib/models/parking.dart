class Parking {
  final String location;
  final int slots;
  final double price;
  final double lat;
  final double lng;
  bool booked;

  Parking({
    required this.location,
    required this.slots,
    required this.price,
    required this.lat,
    required this.lng,
    this.booked = false,
  });
}

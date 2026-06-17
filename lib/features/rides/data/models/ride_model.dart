class RideModel {
  final String id;
  final String riderId;
  final String? driverId;
  final String pickupAddress;
  final String destinationAddress;
  final double pickupLat;
  final double pickupLng;
  final double destinationLat;
  final double destinationLng;
  final String status;
  final double distance;
  final double price;
  final DateTime? createdAt;
  final DateTime? completedAt;

  RideModel({
    required this.id,
    required this.riderId,
    this.driverId,
    required this.pickupAddress,
    required this.destinationAddress,
    required this.pickupLat,
    required this.pickupLng,
    required this.destinationLat,
    required this.destinationLng,
    this.status = "searching",
    this.distance = 0,
    this.price = 0,
    this.createdAt,
    this.completedAt,
  });

  factory RideModel.fromJson(Map<String, dynamic> json) {
    return RideModel(
      id: json['id'],
      riderId: json['rider_id'],
      driverId: json['driver_id'],
      pickupAddress: json['pickup_address'],
      destinationAddress: json['destination_address'],
      pickupLat: json['pickup_lat'].toDouble(),
      pickupLng: json['pickup_lng'].toDouble(),
      destinationLat: json['destination_lat'].toDouble(),
      destinationLng: json['destination_lng'].toDouble(),
      status: json['status'],
      distance: (json['distance'] ?? 0).toDouble(),
      price: (json['price'] ?? 0).toDouble(),
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rider_id': riderId,
      'driver_id': driverId,
      'pickup_address': pickupAddress,
      'destination_address': destinationAddress,
      'pickup_lat': pickupLat,
      'pickup_lng': pickupLng,
      'destination_lat': destinationLat,
      'destination_lng': destinationLng,
      'status': status,
      'distance': distance,
      'price': price,
    };
  }
}

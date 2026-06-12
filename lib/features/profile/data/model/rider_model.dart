class RiderModel {
  final String id;
  final int totalTrips;
  final DateTime? createdAt;

  RiderModel({required this.id, this.totalTrips = 0, this.createdAt});

  factory RiderModel.fromJson(Map<String, dynamic> json) {
    return RiderModel(
      id: json['id'],
      totalTrips: json['total_trips'] ?? 0,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'total_trips': totalTrips,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}

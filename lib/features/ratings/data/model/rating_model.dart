class RatingModel {
  final String id;
  final String rideId;
  final String fromUser;
  final String toUser;
  final int rating;
  final String? comment;
  final DateTime? createdAt;

  RatingModel({
    required this.id,
    required this.rideId,
    required this.fromUser,
    required this.toUser,
    required this.rating,
    this.comment,
    this.createdAt,
  });

  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      id: json['id'],
      rideId: json['ride_id'],
      fromUser: json['from_user'],
      toUser: json['to_user'],
      rating: json['rating'],
      comment: json['comment'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ride_id': rideId,
      'from_user': fromUser,
      'to_user': toUser,
      'rating': rating,
      'comment': comment,
    };
  }
}

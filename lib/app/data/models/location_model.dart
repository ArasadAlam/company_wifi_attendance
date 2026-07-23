class LocationModel {

  final double latitude;
  final double longitude;

  LocationModel({
    required this.latitude,
    required this.longitude,
    required String time
  });

  Map<String, dynamic> toJson() {
    return {
      "latitude": latitude,
      "longitude": longitude,
      "updated_at": DateTime.now()
    };
  }

}
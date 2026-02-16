class Telemetry {
  final String deviceId;
  final DateTime timestamp;
  final double latitude;
  final double longitude;
  final double batteryPct;
  
  Telemetry({
    required this.deviceId,
    required this.timestamp,
    required this.latitude,
    required this.longitude,
    required this.batteryPct,
  });

  factory Telemetry.fromJson(Map<String, dynamic> json){
    return Telemetry(
      deviceId: json['deviceId'],
      timestamp: DateTime.parse(json['timestamp']),
      latitude: json['lat'],
      longitude: json['lon'],
      batteryPct: json['batteryPct'],
    );
  }
}
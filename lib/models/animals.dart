class Animal{
  final String tag;
  final String id;
  final String status;
  final String battery;
  final String latitude;
  final String longitude;
  final String species;
  Animal({
    required this.tag,
    required this.id,
    required this.status,
    required this.battery,
    required this.latitude,
    required this.longitude,
    required this.species,
  });

  factory Animal.fromJson(Map<String, dynamic> json){
    return Animal(
      tag: json['tag'],
      id: json['id'],
      status: json['status'],
      battery: json['battery'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      species: json['species']
    );
  }
}
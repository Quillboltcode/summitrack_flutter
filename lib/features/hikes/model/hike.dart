
class Hike {
  final int? id;
  final String name;
  final String location;
  final int date;
  final bool parkingAvailable;
  final double lengthInKm;
  final String difficulty;
  final String? description;
  final String? estimatedDuration;
  final String? hikeType;
  final String? imageUrl;
  final double? latitude;
  final double? longitude;
  final double? elevationGain;
  final String? routeGeojson;
  final double? startLat;
  final double? startLong;
  final double? endLat;
  final double? endLong;

  Hike({
    this.id,
    required this.name,
    required this.location,
    required this.date,
    required this.parkingAvailable,
    required this.lengthInKm,
    required this.difficulty,
    this.description,
    this.estimatedDuration,
    this.hikeType,
    this.imageUrl,
    this.latitude,
    this.longitude,
    this.elevationGain,
    this.routeGeojson,
    this.startLat,
    this.startLong,
    this.endLat,
    this.endLong,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'location': location,
        'date': date,
        'parkingAvailable': parkingAvailable ? 1 : 0,
        'lengthInKm': lengthInKm,
        'difficulty': difficulty,
        'description': description,
        'estimatedDuration': estimatedDuration,
        'hikeType': hikeType,
        'imageUrl': imageUrl,
        'latitude': latitude,
        'longitude': longitude,
        'elevationGain': elevationGain,
        'routeGeojson': routeGeojson,
        'startLat': startLat,
        'startLong': startLong,
        'endLat': endLat,
        'endLong': endLong,
      };

  factory Hike.fromMap(Map<String, dynamic> m) => Hike(
        id: m['id'],
        name: m['name'],
        location: m['location'],
        date: m['date'],
        parkingAvailable: m['parkingAvailable'] == 1,
        lengthInKm: m['lengthInKm'],
        difficulty: m['difficulty'],
        description: m['description'],
        estimatedDuration: m['estimatedDuration'],
        hikeType: m['hikeType'],
        imageUrl: m['imageUrl'],
        latitude: m['latitude'],
        longitude: m['longitude'],
        elevationGain: m['elevationGain'],
        routeGeojson: m['routeGeojson'],
        startLat: m['startLat'],
        startLong: m['startLong'],
        endLat: m['endLat'],
        endLong: m['endLong'],
      );

      
}

extension _HikeConverter on Hike {
  // converts drift's generated HikeData ➜ our own Hike model
  Hike toModel() => Hike(
    id: id,
    name: name,
    location: location,
    date: date,
    parkingAvailable: parkingAvailable,
    lengthInKm: lengthInKm,
    difficulty: difficulty,
    description: description,
    estimatedDuration: estimatedDuration,
    hikeType: hikeType,
    imageUrl: imageUrl,
    latitude: latitude,
    longitude: longitude,
    elevationGain: elevationGain,
    routeGeojson: routeGeojson,
    startLat: startLat,
    startLong: startLong,
    endLat: endLat,
    endLong: endLong,
  );
}
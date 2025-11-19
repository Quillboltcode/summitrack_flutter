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
      );
}
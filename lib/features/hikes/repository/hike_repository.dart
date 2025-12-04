// # lib/features/hikes/repository/hike_repository.dart
import '../../../core/database/app_database.dart' hide Hike;
import 'package:drift/drift.dart';
import '../model/hike.dart';

class HikeRepository {
  const HikeRepository();

  Future<void> addHike(Hike hike) async {
    await database.insertHike(
      HikesCompanion.insert(
        name: hike.name,
        location: hike.location,
        date: hike.date,
        parkingAvailable: hike.parkingAvailable,
        lengthInKm: hike.lengthInKm,
        difficulty: hike.difficulty,
        description: Value(hike.description),
        estimatedDuration: Value(hike.estimatedDuration),
        hikeType: Value(hike.hikeType),
        imageUrl: Value(hike.imageUrl),
        // Added new fields
        latitude: Value(hike.latitude),
        longitude: Value(hike.longitude),
        elevationGain: Value(hike.elevationGain),
        routeGeojson: Value(hike.routeGeojson),
        startLat: Value(hike.startLat),
        startLong: Value(hike.startLong),
        endLat: Value(hike.endLat),
        endLong: Value(hike.endLong),
      ),
    );
  }

  Future<List<Hike>> getHikes() async {
    final rows = await database.allHikes();
    return rows
        .map(
          (r) => Hike(
            id: r.id,
            name: r.name,
            location: r.location,
            date: r.date,
            parkingAvailable: r.parkingAvailable,
            lengthInKm: r.lengthInKm,
            difficulty: r.difficulty,
            description: r.description,
            estimatedDuration: r.estimatedDuration,
            hikeType: r.hikeType,
            imageUrl: r.imageUrl,
            // Added new fields
            latitude: r.latitude,
            longitude: r.longitude,
            elevationGain: r.elevationGain,
            routeGeojson: r.routeGeojson,
            startLat: r.startLat,
            startLong: r.startLong,
            endLat: r.endLat,
            endLong: r.endLong,
          ),
        )
        .toList();
  }

  Future<Hike?> getHike(int id) async {
    final row = await database.hikeById(id);
    if (row == null) return null;
    return Hike(
      id: row.id,
      name: row.name,
      location: row.location,
      date: row.date,
      parkingAvailable: row.parkingAvailable,
      lengthInKm: row.lengthInKm,
      difficulty: row.difficulty,
      description: row.description,
      estimatedDuration: row.estimatedDuration,
      hikeType: row.hikeType,
      imageUrl: row.imageUrl,
      // Added new fields
      latitude: row.latitude,
      longitude: row.longitude,
      elevationGain: row.elevationGain,
      routeGeojson: row.routeGeojson,
      startLat: row.startLat,
      startLong: row.startLong,
      endLat: row.endLat,
      endLong: row.endLong,
    );
  }

  Future<void> editHike(Hike hike) async {
    await database.updateHike(
      HikesCompanion(
        id: Value(hike.id!), // must be non-null for update
        name: Value(hike.name),
        location: Value(hike.location),
        date: Value(hike.date),
        parkingAvailable: Value(hike.parkingAvailable),
        lengthInKm: Value(hike.lengthInKm),
        difficulty: Value(hike.difficulty),
        description: Value(hike.description),
        estimatedDuration: Value(hike.estimatedDuration),
        hikeType: Value(hike.hikeType),
        imageUrl: Value(hike.imageUrl),
        // Added new fields
        latitude: Value(hike.latitude),
        longitude: Value(hike.longitude),
        elevationGain: Value(hike.elevationGain),
        routeGeojson: Value(hike.routeGeojson),
        startLat: Value(hike.startLat),
        startLong: Value(hike.startLong),
        endLat: Value(hike.endLat),
        endLong: Value(hike.endLong),
      ),
    );
  }

  Future<void> deleteHike(int id) async => await database.deleteHike(id);
}

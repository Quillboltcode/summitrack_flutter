
import '../../../core/database/app_database.dart' hide Hike;
import 'package:drift/drift.dart';
import '../model/hike.dart';

class HikeRepository {
  const HikeRepository();

  Future<void> addHike(Hike hike) async {
    await database.insertHike(HikesCompanion.insert(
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
    ));
  }

  Future<List<Hike>> getHikes() async {
    final rows = await database.allHikes();
    return rows
        .map((r) => Hike(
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
            ))
        .toList();
  }
}
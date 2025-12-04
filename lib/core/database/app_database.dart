import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/* ---------- table ---------- */
class Hikes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get location => text()();
  IntColumn get date => integer()();
  BoolColumn get parkingAvailable => boolean()();
  RealColumn get lengthInKm => real()();
  TextColumn get difficulty => text()();
  TextColumn get description => text().nullable()();
  TextColumn get estimatedDuration => text().nullable()();
  TextColumn get hikeType => text().nullable()();
  TextColumn get imageUrl => text().nullable()();

  // Columns for single-point location
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();

  // Columns for route data
  RealColumn get elevationGain => real().nullable()();
  TextColumn get routeGeojson => text().nullable()();
  RealColumn get startLat => real().nullable()();
  RealColumn get startLong => real().nullable()();
  RealColumn get endLat => real().nullable()();
  RealColumn get endLong => real().nullable()();
}

/* ---------- database ---------- */
@DriftDatabase(tables: [Hikes])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2; // Incremented from 1 to 2

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (migrator, from, to) async {
          if (from < 2) {
            // In version 2, we add all the new route-related columns
            // We must add them one by one
            await migrator.addColumn(hikes, hikes.latitude);
            await migrator.addColumn(hikes, hikes.longitude);
            await migrator.addColumn(hikes, hikes.elevationGain);
            await migrator.addColumn(hikes, hikes.routeGeojson);
            await migrator.addColumn(hikes, hikes.startLat);
            await migrator.addColumn(hikes, hikes.startLong);
            await migrator.addColumn(hikes, hikes.endLat);
            await migrator.addColumn(hikes, hikes.endLong);
          }
        },
      );

  Future<int> insertHike(HikesCompanion companion) =>
      into(hikes).insert(companion);

  Future<List<Hike>> allHikes() =>
      (select(hikes)..orderBy([(t) => OrderingTerm.desc(t.date)])).get();

  Future<Hike?> hikeById(int id) =>
      (select(hikes)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<bool> updateHike(HikesCompanion companion) =>
      update(hikes).replace(companion);

  Future<int> deleteHike(int id) =>
      (delete(hikes)..where((t) => t.id.equals(id))).go();
}

/* ---------- single connection helper ---------- */
QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'summitrack_db',
    native: const DriftNativeOptions(
      // optional: enable background isolates on mobile/desktop
      databasePath: null, // uses getApplicationDocumentsDirectory() by default
    ),
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),

      // store data in IndexedDB
    ),
  );
}

/* ---------- global singleton ---------- */
AppDatabase? _db;
AppDatabase get database => _db ??= AppDatabase();

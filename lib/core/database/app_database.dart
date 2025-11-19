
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
}

/* ---------- database ---------- */
@DriftDatabase(tables: [Hikes])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<int> insertHike(HikesCompanion companion) =>
      into(hikes).insert(companion);

  Future<List<Hike>> allHikes() =>
      (select(hikes)..orderBy([(t) => OrderingTerm.desc(t.date)])).get();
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
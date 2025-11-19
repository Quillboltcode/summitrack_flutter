import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:drift/native.dart';
import 'package:summitrack/core/database/app_database.dart';

// ---- fake platform implementation ----
class FakePathProvider extends Fake
    with MockPlatformInterfaceMixin
    implements PathProviderPlatform {
  @override
  Future<String?> getTemporaryPath() async => '.tmp';
  @override
  Future<String?> getApplicationDocumentsPath() async => '.test_docs';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    // inject the fake before any drift call
    PathProviderPlatform.instance = FakePathProvider();
  });

  late AppDatabase db;

  setUp(() => db = AppDatabase());
  tearDown(() => db.close());

  test('insert and read hike', () async {
    final id = await db.insertHike(HikesCompanion.insert(
      name: 'Ridge run',
      location: 'Alps',
      date: DateTime.now().millisecondsSinceEpoch,
      parkingAvailable: true,
      lengthInKm: 12.3,
      difficulty: 'Moderate',
    ));

    final hikes = await db.allHikes();
    expect(hikes.length, 1);
    expect(hikes.first.name, 'Ridge run');
    expect(hikes.first.id, id);
  });
}
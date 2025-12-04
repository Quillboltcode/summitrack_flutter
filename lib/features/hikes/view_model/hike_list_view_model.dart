import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../model/hike.dart';
import '../../../core/providers.dart';

part 'hike_list_view_model.g.dart';

@riverpod
class HikeList extends _$HikeList {
  @override
  List<Hike> build() {
    _load();
    return [];
  }

  Future<void> _load() async {
    final repo = ref.read(hikeRepoProvider);
    state = await repo.getHikes();
  }

  Future<void> refresh() async {
    await _load();
  }

  Future<void> addDummy() async {
    final dummy = Hike(
      name: 'Demo ridge',
      location: 'Alps',
      date: DateTime.now().millisecondsSinceEpoch,
      parkingAvailable: true,
      lengthInKm: 12.3,
      difficulty: 'Moderate',
      description: 'Nice walk',
      estimatedDuration: '5 h',
      hikeType: 'Loop',
    );
    await ref.read(hikeRepoProvider).addHike(dummy);
    await _load(); // refresh
  }
}
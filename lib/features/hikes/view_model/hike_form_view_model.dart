// lib/features/hikes/view_model/hike_form_view_model.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../model/hike.dart';
import '../repository/hike_repository.dart';
import '../../../core/providers.dart';
import 'hike_list_view_model.dart'; // Import the list provider

part 'hike_form_view_model.g.dart';

@riverpod
class HikeForm extends _$HikeForm {
  @override
  FutureOr<Hike?> build(int? hikeId) async {
    if (hikeId == null) return null; // add mode
    return ref.read(hikeRepoProvider).getHike(hikeId);
  }

  Future<void> save({
    required String name,
    required String location,
    required double length,
    required String difficulty,
    required int date,
    required bool parking,
    String? description,
    String? duration,
    String? type,
    String? imageUrl,
    double? latitude,
    double? longitude,
    double? elevationGain,
    String? routeGeojson,
    double? startLat,
    double? startLong,
    double? endLat,
    double? endLong,
  }) async {
    final hike = state.value;
    final companion = Hike(
      id: hike?.id,
      name: name,
      location: location,
      date: date,
      parkingAvailable: parking,
      lengthInKm: length,
      difficulty: difficulty,
      description: description,
      estimatedDuration: duration,
      hikeType: type,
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

    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      if (hike == null) {
        await ref.read(hikeRepoProvider).addHike(companion);
      } else {
        await ref.read(hikeRepoProvider).editHike(companion);
      }
      // Invalidate the list provider to trigger a refresh
      ref.invalidate(hikeListProvider);
      return companion;
    });
  }

  Future<bool> verifyInDatabase() async {
    try {
      final hikes = await ref.read(hikeRepoProvider).getHikes();
      return hikes.isNotEmpty;
    } catch (e) {
      print('Error verifying hike in database: $e');
      return false;
    }
  }
}
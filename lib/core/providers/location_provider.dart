import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:summitrack/core/services/location_service.dart';

part 'location_provider.g.dart';

@riverpod
LocationService locationService(Ref ref) {
  return LocationService();
}

@riverpod
Stream<Position> locationStream(Ref ref) {
  final service = ref.watch(locationServiceProvider);
  return service.positionStream;
}

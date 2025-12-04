// lib/features/hikes/view_model/hike_detail_view_model.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/providers.dart';
import '../model/hike.dart';
import '../repository/hike_repository.dart';
import 'hike_list_view_model.dart'; // Import list provider

part 'hike_detail_view_model.g.dart';

@riverpod
class HikeDetail extends _$HikeDetail {
  @override
  FutureOr<Hike?> build(int id) async {
    return ref.read(hikeRepoProvider).getHike(id);
  }

  Future<void> delete(BuildContext context) async {
    final id = this.id;
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await ref.read(hikeRepoProvider).deleteHike(id);
      // Invalidate the list provider to trigger a refresh
      ref.invalidate(hikeListProvider);
    });

    // After the operation, navigate if it was successful and the context is still mounted
    if (context.mounted && !result.hasError) {
      context.goNamed('home');
    }

    // Finally, update the state with the result of the operation
    state = result;
  }
}

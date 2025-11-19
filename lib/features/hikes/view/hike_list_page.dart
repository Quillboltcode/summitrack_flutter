import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../view_model/hike_list_view_model.dart';

class HikeListPage extends ConsumerWidget {
  const HikeListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hikes = ref.watch(hikeListProvider);          // List<Hike>
    final async = ref.watch(hikeListProvider.select((_) => false))
        ? const Center(child: CircularProgressIndicator())
        : null;                                         // simple sync list

    return Scaffold(
      appBar: AppBar(title: const Text('SummitTrack')),
      body: hikes.isEmpty
          ? const Center(child: Text('No hikes'))
          : ListView.builder(
              itemCount: hikes.length,
              itemBuilder: (_, i) {
                final h = hikes[i];
                return ListTile(
                  title: Text(h.name),
                  subtitle: Text('${h.lengthInKm} km – ${h.difficulty}'),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: ref.read(hikeListProvider.notifier).addDummy,
        tooltip: 'Add dummy hike',
        child: const Icon(Icons.add),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:summitrack/features/hikes/model/hike.dart';
import '../view_model/hike_list_view_model.dart';

class HikeListPage extends ConsumerStatefulWidget {
  const HikeListPage({super.key});

  @override
  ConsumerState<HikeListPage> createState() => _HikeListPageState();
}

class _HikeListPageState extends ConsumerState<HikeListPage>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(hikeListProvider.notifier).refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        final hikes = ref.watch(hikeListProvider);
        // Use 2 columns on mobile (<600px) and 3 on tablet/desktop
        final isWide = MediaQuery.of(context).size.width > 600;

        return Scaffold(
          appBar: AppBar(title: const Text('SummitTrack')),
          body: hikes.isEmpty
              ? const Center(child: Text('No hikes'))
              : GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isWide ? 3 : 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: hikes.length,
                  itemBuilder: (context, i) {
                    final h = hikes[i];
                    return _HikeCard(hike: h);
                  },
                ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => context.pushNamed('hike-form'),
            tooltip: 'Add hike',
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}

/* ---------- reusable card ---------- */
class _HikeCard extends StatelessWidget {
  final Hike hike;
  const _HikeCard({required this.hike});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed('hike-detail',
          pathParameters: {'id': hike.id.toString()}),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // hero image
            Expanded(
              flex: 3,
              child: Hero(
                tag: 'hike_${hike.id}',
                child: (hike.imageUrl != null && hike.imageUrl!.isNotEmpty)
                    ? Image.network(
                        hike.imageUrl!,
                        fit: BoxFit.cover,
                        // In case the network image fails, show the local asset as a fallback
                        errorBuilder: (context, error, stackTrace) => Image.asset(
                          'assets/images/hiking_small.jpg',
                          fit: BoxFit.cover,
                        ),
                      )
                    // If there is no image URL, show the local asset directly
                    : Image.asset(
                        'assets/images/hiking_small.jpg',
                        fit: BoxFit.cover,
                      ),
              ),
            ),
            // info
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(hike.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    Text(
                      '${hike.lengthInKm} km · ${hike.difficulty}',
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

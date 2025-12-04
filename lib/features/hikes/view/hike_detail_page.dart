// lib/features/hikes/view/hike_detail_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:summitrack/core/widgets/route_map_display.dart';
import 'package:summitrack/features/hikes/model/hike.dart';
import 'package:summitrack/features/hikes/model/route.dart';
import '../view_model/hike_detail_view_model.dart';

class HikeDetailPage extends ConsumerWidget {
  const HikeDetailPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = int.parse(GoRouterState.of(context).pathParameters['id']!);
    final asyncHike = ref.watch(hikeDetailProvider(id));

    return Scaffold(
      body: asyncHike.when(
        data: (hike) => hike == null
            ? const Center(child: Text('Not found'))
            : _HikeDetailContent(hike: hike, id: id, ref: ref),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
      ),
    );
  }
}

/* ---------- placeholder image widget ---------- */
class _PlaceholderImage extends StatelessWidget {
  const _PlaceholderImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF87CEEB), // Sky blue
            Color(0xFFE0F6FF), // Light blue
          ],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Mountains
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: CustomPaint(
              size: const Size.fromHeight(80),
              painter: _MountainPainter(),
            ),
          ),
          // Icon
          const Icon(Icons.landscape, size: 48, color: Colors.white70),
        ],
      ),
    );
  }
}

class _MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF8B7355)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);
    path.lineTo(size.width * 0.25, size.height * 0.4);
    path.lineTo(size.width * 0.5, size.height);
    path.close();

    canvas.drawPath(path, paint);

    final paint2 = Paint()
      ..color = const Color(0xFFA0826D)
      ..style = PaintingStyle.fill;

    final path2 = Path();
    path2.moveTo(size.width * 0.3, size.height);
    path2.lineTo(size.width * 0.6, size.height * 0.3);
    path2.lineTo(size.width * 0.9, size.height);
    path2.close();

    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(_MountainPainter oldDelegate) => false;
}

/* ---------- pure UI widget ---------- */
class _HikeDetailContent extends StatelessWidget {
  final Hike hike;
  final int id;
  final WidgetRef ref;
  const _HikeDetailContent({
    required this.hike,
    required this.id,
    required this.ref,
  });

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Hike'),
        content: const Text('Are you sure you want to delete this hike?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx); // close dialog
              // The view model will now handle navigation after deleting
              await ref.read(hikeDetailProvider(id).notifier).delete(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  /// Opens the route detail page with the hike's route
  void _openRouteDetail(BuildContext context) {
    final route = _getHikeRoute();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text('${hike.name} Route')),
          body: RouteMapDisplay(
            route: route,
            hikeName: hike.name,
            onExport: () {
              // Handle export if needed
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Export not implemented yet')),
              );
            },
          ),
        ),
      ),
    );
  }

  /// Constructs a HikeRoute object from the hike data
  HikeRoute _getHikeRoute() {
    // 1. Try to parse the route from GeoJSON
    if (hike.routeGeojson != null && hike.routeGeojson!.isNotEmpty) {
      try {
        return HikeRoute.fromGeoJson(
          hike.routeGeojson!,
          elevationGain: hike.elevationGain,
          startLat: hike.startLat,
          startLong: hike.startLong,
          endLat: hike.endLat,
          endLong: hike.endLong,
        );
      } catch (e) {
        // Fall through to fallback
      }
    } 
    
    // 2. Fallback: Create a single-point route from hike location
    if (hike.latitude != null && hike.longitude != null) {
      return HikeRoute(
        points: [RoutePoint(latitude: hike.latitude!, longitude: hike.longitude!)],
        elevationGain: hike.elevationGain,
      );
    }
    
    // 3. Return an empty route if no location data exists
    return HikeRoute(points: []);
  }

  @override
  Widget build(BuildContext context) {
    final duration = hike.estimatedDuration ?? 'N/A';
    
    // Calculate distance from route if available, otherwise use hike.lengthInKm
    final route = _getHikeRoute();
    final calculatedDistance = route.points.isNotEmpty 
        ? route.calculateDistance() 
        : hike.lengthInKm;

    return Stack(
      children: [
        // Main content
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Hero Image
              Hero(
                tag: 'hike_${hike.id}',
                child: SizedBox(
                  height: 280,
                  child: hike.imageUrl != null && hike.imageUrl!.isNotEmpty
                      ? Image.network(
                          hike.imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Image.asset('assets/images/hiking_small.jpg', fit: BoxFit.cover),
                        )
                      : Image.asset('assets/images/hiking_small.jpg', fit: BoxFit.cover),
                ),
              ),
              
              // Content Section
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      hike.name,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    
                    // Location
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          hike.location,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    // Stats Bar
                    _StatsBar(
                      distance: calculatedDistance,
                      duration: duration,
                      difficulty: hike.difficulty,
                    ),
                    const SizedBox(height: 24),
                    
                    // Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: _ActionButton(
                            label: 'Details',
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ActionButton(
                            label: 'Route Detail', // Changed from Route List
                            onPressed: () => _openRouteDetail(context),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ActionButton(
                            label: 'Reviews',
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    
                    // Description
                    if (hike.description != null && hike.description!.isNotEmpty) ...[
                      Text(
                        'About this hike',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        hike.description!,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                    const SizedBox(height: 100), // Space for button
                  ],
                ),
              ),
            ],
          ),
        ),
        
        // Top Bar with Back, Edit and Delete
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  // Edit and Delete buttons
                  Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.edit, color: Colors.white),
                          onPressed: () => context.pushNamed('hike-edit', pathParameters: {'id': id.toString()}),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.white),
                          onPressed: () => _showDeleteConfirmation(context),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        
        // Start Trip Button at Bottom
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // TODO: Implement start trip functionality
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'Start your trip',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/* ---------- Stats Bar Widget ---------- */
class _StatsBar extends StatelessWidget {
  final double distance;
  final String duration;
  final String difficulty;

  const _StatsBar({
    required this.distance,
    required this.duration,
    required this.difficulty,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _StatItem(
          icon: Icons.directions_walk,
          value: '${distance.toStringAsFixed(2)} km', // Formatted to 2 decimal places
          label: 'Distance',
        ),
        _StatItem(
          icon: Icons.schedule,
          value: duration,
          label: 'Duration',
        ),
        _StatItem(
          icon: Icons.trending_up,
          value: difficulty,
          label: 'Difficulty',
        ),
      ],
    );
  }
}

/* ---------- Stat Item Widget ---------- */
class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 24, color: Colors.green),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}

/* ---------- Action Button Widget ---------- */
class _ActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
        side: const BorderSide(color: Colors.grey),
      ),
      child: Text(label),
    );
  }
}

// lib/core/router/app_router.dart
import 'package:go_router/go_router.dart';
import '../../features/hikes/view/hike_list_page.dart';
import '../../features/hikes/view/hike_detail_page.dart';
import '../../features/hikes/view/hike_form_page.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HikeListPage(),
      routes: [
        GoRoute(
          path: 'hike/:id', // /hike/42
          name: 'hike-detail',
          builder: (_, __) => const HikeDetailPage(),
        ),
        GoRoute(
          path: 'hike-form', // /hike-form
          name: 'hike-form',
          builder: (_, __) => const HikeFormPage(),
        ),
        // Add the edit route accepting an ID
        GoRoute(
          path: 'hike-edit/:id',
          name: 'hike-edit',
          builder: (context, state) {
            final id = int.tryParse(state.pathParameters['id'] ?? '');
            return HikeFormPage(hikeId: id);
          },
        ),
      ],
    ),
  ],
);

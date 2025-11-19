import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/hikes/repository/hike_repository.dart';

final hikeRepoProvider = Provider((_) => const HikeRepository());
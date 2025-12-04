import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // AppDatabase(); // Delete the extra instance as it's not needed here
  runApp(const ProviderScope(child: HikingApp()));
}

// final database = Provider<AppDatabase>((ref) => AppDatabase()));

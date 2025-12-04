import 'package:flutter/material.dart';
import 'features/hikes/view/hike_list_page.dart';
import 'core/app_router.dart';
class HikingApp extends StatelessWidget {
  const HikingApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SummitTrack',
      theme: ThemeData(useMaterial3: true),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
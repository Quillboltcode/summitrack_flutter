import 'package:flutter/material.dart';
import 'features/hikes/view/hike_list_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SummitTrack',
      theme: ThemeData(useMaterial3: true),
      home: const HikeListPage(),
    );
  }
}
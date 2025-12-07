import 'package:assignment_6/gps_home_screen.dart';
import 'package:flutter/material.dart';

import 'home_screen.dart';


void main() {
  runApp(MapApp());
}

class MapApp extends StatelessWidget {
  const MapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(),
    );
  }
}
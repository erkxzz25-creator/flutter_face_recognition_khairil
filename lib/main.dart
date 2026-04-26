import 'package:flutter/material.dart';
import 'camera_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // biar konsisten dengan Flutter terbaru

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: CameraPage());
  }
}

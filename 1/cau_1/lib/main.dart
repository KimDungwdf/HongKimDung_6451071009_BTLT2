// File: lib/main.dart
import 'package:flutter/material.dart';
import 'views/profile_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài tập 1',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const ProfileView(), // Gọi màn hình Profile từ thư mục views
    );
  }
}
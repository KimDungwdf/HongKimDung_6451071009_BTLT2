import 'package:flutter/material.dart';
import '../views/dashboard_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài tập 9',
      theme: ThemeData(
        primarySwatch: Colors.teal, // Đổi tông màu chính thành màu xanh ngọc
      ),
      home: const DashboardView(),
    );
  }
}
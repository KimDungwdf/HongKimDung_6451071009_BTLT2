import 'package:flutter/material.dart';
import '../views/menu_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài tập 5',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MenuView(),
    );
  }
}
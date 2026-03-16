import 'package:flutter/material.dart';
import '../views/store_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài tập 4',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const StoreView(),
    );
  }
}
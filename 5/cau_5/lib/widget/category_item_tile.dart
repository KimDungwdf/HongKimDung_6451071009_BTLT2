import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryItemTile extends StatelessWidget {
  final CategoryItem item;

  const CategoryItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Text(
        item.icon,
        style: const TextStyle(fontSize: 24),
      ),
      title: Text(item.title),
    );
  }
}
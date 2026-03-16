import '../models/category.dart';

List<Category> getCategories() {
  return [
    Category(
      headerValue: 'Fruits',
      expandedItems: [
        CategoryItem(title: 'Apple', icon: '🍎'),
        CategoryItem(title: 'Banana', icon: '🍌'),
        CategoryItem(title: 'Orange', icon: '🍊'),
      ],
    ),
    Category(
      headerValue: 'Vegetables',
      expandedItems: [
        CategoryItem(title: 'Carrot', icon: '🥕'),
        CategoryItem(title: 'Broccoli', icon: '🥦'),
        CategoryItem(title: 'Tomato', icon: '🍅'),
      ],
    ),
    Category(
      headerValue: 'Drinks',
      expandedItems: [
        CategoryItem(title: 'Water', icon: '💧'),
        CategoryItem(title: 'Coffee', icon: '☕'),
        CategoryItem(title: 'Juice', icon: '🧃'),
      ],
    ),
  ];
}
class CategoryItem {
  final String title;
  final String icon;

  CategoryItem({required this.title, required this.icon});
}

class Category {
  final String headerValue;
  final List<CategoryItem> expandedItems;
  bool isExpanded;

  Category({
    required this.headerValue,
    required this.expandedItems,
    this.isExpanded = false,
  });
}
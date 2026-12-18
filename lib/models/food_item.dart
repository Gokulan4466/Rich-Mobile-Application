class FoodItem {
  const FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.emoji,
  });

  final String id;
  final String name;
  final String description;
  final String category;
  final double price;
  final String emoji;
}

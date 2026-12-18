import 'package:flutter/foundation.dart';
import '../models/food_item.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, int> _items = {};
  final Map<String, FoodItem> _catalog = {};

  Map<String, int> get items => Map.unmodifiable(_items);
  int get itemCount => _items.values.fold(0, (sum, quantity) => sum + quantity);
  double get total => _items.entries.fold(0, (sum, entry) =>
      sum + (_catalog[entry.key]?.price ?? 0) * entry.value);
  List<FoodItem> get cartFoods => _items.keys.map((id) => _catalog[id]!).toList();

  int quantityOf(String id) => _items[id] ?? 0;

  void add(FoodItem food) {
    _catalog[food.id] = food;
    _items.update(food.id, (quantity) => quantity + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void removeOne(FoodItem food) {
    final quantity = _items[food.id] ?? 0;
    if (quantity <= 1) {
      _items.remove(food.id);
    } else {
      _items[food.id] = quantity - 1;
    }
    notifyListeners();
  }

  void removeAll(String id) {
    _items.remove(id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

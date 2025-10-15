import 'package:flutter/foundation.dart';
import 'package:store_app/models/product_model.dart';

class FavoritesProvider with ChangeNotifier {
  final Map<int, ProductModel> _items = {};

  bool isFavorite(int id) => _items.containsKey(id);

  void toggle(ProductModel product) {
    if (isFavorite(product.id)) {
      _items.remove(product.id);
    } else {
      _items[product.id] = product;
    }
    notifyListeners();
  }

  List<ProductModel> get items => _items.values.toList(growable: false);
  int get count => _items.length;
}

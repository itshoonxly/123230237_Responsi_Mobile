// lib/providers/cart_provider.dart

import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/product.dart';

class CartItem {
  final int id;
  final String title;
  final double price;
  final String image;
  final double rating;
  final int ratingCount;

  CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.rating,
    required this.ratingCount,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'price': price,
        'image': image,
        'rating': rating,
        'ratingCount': ratingCount,
      };

  factory CartItem.fromMap(Map<dynamic, dynamic> map) => CartItem(
        id: map['id'] as int,
        title: map['title'] as String,
        price: (map['price'] as num).toDouble(),
        image: map['image'] as String,
        rating: (map['rating'] as num).toDouble(),
        ratingCount: map['ratingCount'] as int,
      );

  factory CartItem.fromProduct(Product product) => CartItem(
        id: product.id,
        title: product.title,
        price: product.price,
        image: product.image,
        rating: product.rating.rate,
        ratingCount: product.rating.count,
      );
}

class CartProvider extends ChangeNotifier {
  static const String _boxName = 'cart_box';
  late Box _box;
  List<CartItem> _items = [];

  List<CartItem> get items => _items;
  int get itemCount => _items.length;

  Future<void> init() async {
    _box = await Hive.openBox(_boxName);
    _loadFromHive();
  }

  void _loadFromHive() {
    _items = _box.values
        .map((e) => CartItem.fromMap(e as Map))
        .toList();
    notifyListeners();
  }

  bool isInCart(int productId) {
    return _items.any((item) => item.id == productId);
  }

  Future<void> addToCart(Product product) async {
    if (!isInCart(product.id)) {
      final item = CartItem.fromProduct(product);
      await _box.put(product.id.toString(), item.toMap());
      _items.add(item);
      notifyListeners();
    }
  }

  Future<void> removeFromCart(int productId) async {
    await _box.delete(productId.toString());
    _items.removeWhere((item) => item.id == productId);
    notifyListeners();
  }

  Future<void> clearCart() async {
    await _box.clear();
    _items.clear();
    notifyListeners();
  }
}

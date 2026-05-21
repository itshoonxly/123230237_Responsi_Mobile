import 'package:hive/hive.dart';

part 'favorite_product.g.dart';

@HiveType(typeId: 0)
class FavoriteProduct extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String? imageUrl;

  @HiveField(3)
  final double? rating;

  @HiveField(4)
  final List<String> category;

  @HiveField(5)
  final String? description;

  @HiveField(6)
  final double? price;

  FavoriteProduct({
    required this.id,
    required this.title,
    this.imageUrl,
    this.rating,
    this.category = const [],
    this.description,
    this.price,
  });

  factory FavoriteProduct.fromJson(Map<String, dynamic> json) {
    return FavoriteProduct(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      imageUrl: json['image']?['medium'] ?? json['image']?['original'],
      rating: (json['rating'] as num?)?.toDouble(),
      category: List<String>.from(json['category'] ?? []),
      description: json['description'],
      price: (json['price'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'image': {'medium': imageUrl},
      'rating': rating,
      'category': category,
      'description': description,
      'price': price,
    };
  }
}

class FoodModel {
  final String id;
  final String name;
  final String description;
  final String image;
  final String video;
  final double rating;
  final num price;
  final String restaurantId;

  FoodModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.video,
    required this.rating,
    required this.price,
    required this.restaurantId,
  });

  factory FoodModel.fromMap(String id, Map<String, dynamic> data) {
    return FoodModel(
      id: id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      image: data['imageUrl'] ?? '',
      video: data['videoUrl'] ?? '',
      rating: (data['rating'] ?? 0).toDouble(),
      price: data['price'] ?? 0,
      restaurantId: data['restaurantId'] ?? '',
    );
  }
}
class FavoriteDummyModel {
  final String name;
  final int price;
  final String imageUrl;
  final double? originalPrice;
  final double rating;
  final int sold;
  final double? discountPercent;
  final String category;

const FavoriteDummyModel({
    required this.name,
    required this.price,
    required this.imageUrl,
    this.originalPrice,
    required this.rating,
    required this.sold,
    this.discountPercent = 0, required this.category,
  });
}

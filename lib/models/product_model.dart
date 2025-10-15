class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String image;
  final RatingModel? rating; // خليتها اختيارية لأن بعض الـ APIs قد ترجعها null
  final String category;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.rating,
    required this.category,
  });

  factory ProductModel.fromJson(dynamic jsonData) {
    final idVal = (jsonData['id'] is String)
        ? int.tryParse(jsonData['id']) ?? 0
        : (jsonData['id'] ?? 0) as int;

    final priceVal = (jsonData['price'] is num)
        ? (jsonData['price'] as num).toDouble()
        : double.tryParse('${jsonData['price']}') ?? 0.0;

    RatingModel? ratingVal;
    if (jsonData['rating'] != null) {
      ratingVal = RatingModel.fromJson(jsonData['rating']);
    }

    return ProductModel(
      id: idVal,
      title: (jsonData['title'] ?? '').toString(),
      price: priceVal,
      description: (jsonData['description'] ?? '').toString(),
      image: (jsonData['image'] ?? '').toString(),
      category: (jsonData['category'] ?? '').toString(),
      rating: ratingVal,
    );
  }
}

class RatingModel {
  final double rate;
  final int count;

  RatingModel({required this.rate, required this.count});

  factory RatingModel.fromJson(dynamic jsonData) {
    final rateVal = (jsonData['rate'] is num)
        ? (jsonData['rate'] as num).toDouble()
        : double.tryParse('${jsonData['rate']}') ?? 0.0;

    final countVal = (jsonData['count'] is String)
        ? int.tryParse(jsonData['count']) ?? 0
        : (jsonData['count'] ?? 0) as int;

    return RatingModel(rate: rateVal, count: countVal);
  }
}

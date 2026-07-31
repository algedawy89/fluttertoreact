class MealModel {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final String category;
  final String branchId;
  final bool hasOffer;
  final double offerPrice;
  final int discountPercentage;
  final bool isVisible;
  final String description;

  MealModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.category,
    required this.branchId,
    this.hasOffer = false,
    this.offerPrice = 0.0,
    this.discountPercentage = 0,
    this.isVisible = true,
    this.description = '',
  });

  double get effectivePrice => (hasOffer && offerPrice > 0) ? offerPrice : price;

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      category: json['category'] ?? '',
      branchId: json['branchId'] ?? '',
      hasOffer: json['hasOffer'] ?? false,
      offerPrice: (json['offerPrice'] as num?)?.toDouble() ?? 0.0,
      discountPercentage: json['discountPercentage'] ?? 0,
      isVisible: json['isVisible'] ?? true,
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'price': price,
      'category': category,
      'branchId': branchId,
      'hasOffer': hasOffer,
      'offerPrice': offerPrice,
      'discountPercentage': discountPercentage,
      'isVisible': isVisible,
      'description': description,
    };
  }
}

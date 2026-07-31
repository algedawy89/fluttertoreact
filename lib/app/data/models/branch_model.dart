import 'wallet_model.dart';
import 'review_model.dart';

class BranchPhone {
  final String number;
  final bool isWhatsApp;

  BranchPhone({required this.number, required this.isWhatsApp});

  factory BranchPhone.fromJson(Map<String, dynamic> json) {
    return BranchPhone(
      number: json['number'] ?? '',
      isWhatsApp: json['isWhatsApp'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'isWhatsApp': isWhatsApp,
    };
  }
}

class BranchModel {
  final String id;
  final String name;
  final String imageUrl;
  final String address;
  final String description;
  final double minOrder;
  final bool isOpen;
  final String governorate;
  final String morningHours;
  final String eveningHours;
  final double latitude;
  final double longitude;
  final List<BranchPhone> phones;
  final List<WalletModel> wallets;
  final List<ReviewModel> reviews;
  final double rating;

  BranchModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.address,
    required this.description,
    required this.minOrder,
    required this.isOpen,
    required this.governorate,
    required this.morningHours,
    required this.eveningHours,
    required this.latitude,
    required this.longitude,
    required this.phones,
    required this.wallets,
    required this.reviews,
    required this.rating,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      address: json['address'] ?? '',
      description: json['description'] ?? '',
      minOrder: (json['minOrder'] as num?)?.toDouble() ?? 0.0,
      isOpen: json['isOpen'] ?? true,
      governorate: json['governorate'] ?? '',
      morningHours: json['morningHours'] ?? 'من 6:00 ص حتى 11:00 ص',
      eveningHours: json['eveningHours'] ?? 'من 4:30 م حتى 11:00 م',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 15.369444,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 44.191000,
      phones: (json['phones'] as List<dynamic>?)
              ?.map((e) => BranchPhone.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      wallets: (json['wallets'] as List<dynamic>?)
              ?.map((e) => WalletModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      reviews: (json['reviews'] as List<dynamic>?)
              ?.map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      rating: (json['rating'] as num?)?.toDouble() ?? 4.8,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'address': address,
      'description': description,
      'minOrder': minOrder,
      'isOpen': isOpen,
      'governorate': governorate,
      'morningHours': morningHours,
      'eveningHours': eveningHours,
      'latitude': latitude,
      'longitude': longitude,
      'phones': phones.map((e) => e.toJson()).toList(),
      'wallets': wallets.map((e) => e.toJson()).toList(),
      'reviews': reviews.map((e) => e.toJson()).toList(),
      'rating': rating,
    };
  }
}

import 'meal_model.dart';

class CartItemModel {
  final MealModel meal;
  int quantity;
  final String branchId;
  final String branchName;

  CartItemModel({
    required this.meal,
    this.quantity = 1,
    required this.branchId,
    required this.branchName,
  });

  double get totalPrice => meal.effectivePrice * quantity;

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      meal: MealModel.fromJson(json['meal'] as Map<String, dynamic>),
      quantity: json['quantity'] ?? 1,
      branchId: json['branchId'] ?? '',
      branchName: json['branchName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'meal': meal.toJson(),
      'quantity': quantity,
      'branchId': branchId,
      'branchName': branchName,
    };
  }
}

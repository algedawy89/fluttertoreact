import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/models/cart_item_model.dart';
import '../data/models/meal_model.dart';
import '../data/models/branch_model.dart';
import 'auth_service.dart';
import '../../core/theme/app_colors.dart';

class CartService extends GetxService {
  static CartService get to => Get.find();

  final RxList<CartItemModel> cartItems = <CartItemModel>[].obs;
  final Rxn<BranchModel> activeBranch = Rxn<BranchModel>();

  int get totalItemCount => cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

  bool canAddToCart({required BranchModel branch, required BuildContext context}) {
    // 1. Check if user is logged in
    if (!AuthService.to.isLoggedIn) {
      _showRestrictionModal(
        context: context,
        title: "تسجيل الدخول مطلوب 🔐",
        message:
            "تصفحك كضيف يسمح لك باستعراض قائمة الطعام فقط. يرجى تسجيل الدخول أو إنشاء حساب للتفاعل مع السلة وإجراء الطلبات.",
        actionText: "تسجيل الدخول الآن",
        onAction: () => Get.toNamed('/login'),
      );
      return false;
    }

    // 2. Check if branch is open
    if (!branch.isOpen) {
      _showRestrictionModal(
        context: context,
        title: "الفرع مغلق حالياً 🔴",
        message:
            "نعتذر منك، فرع (${branch.name}) مغلق في الوقت الحالي ولا يستقبل طلبات إضافة إلى السلة. يمكنك تصفح الوجبات وأوقات العمل فقط.",
        actionText: "حسناً، فهمت",
        onAction: () => Get.back(),
      );
      return false;
    }

    return true;
  }

  void addToCart(MealModel meal, BranchModel branch, BuildContext context, {int quantity = 1}) {
    if (!canAddToCart(branch: branch, context: context)) return;

    // Check if adding from a different branch
    if (activeBranch.value != null && activeBranch.value!.id != branch.id && cartItems.isNotEmpty) {
      Get.dialog(
        AlertDialog(
          title: const Text("تغيير الفرع الحالي"),
          content: Text(
            "تحتوي السلة على عناصر من (${activeBranch.value!.name}). هل ترغب بمسح السلة والبدء بالطلب من (${branch.name})؟",
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text("إلغاء"),
            ),
            ElevatedButton(
              onPressed: () {
                cartItems.clear();
                activeBranch.value = branch;
                _addItem(meal, branch, quantity: quantity);
                Get.back();
                Get.snackbar(
                  "تم الإضافة للسلة 🛒",
                  "تمت إضافة ($quantity × ${meal.name}) إلى السلة بنجاح.",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: AppColors.primary,
                  colorText: Colors.white,
                );
              },
              child: const Text("مسح وإضافة"),
            ),
          ],
        ),
      );
      return;
    }

    activeBranch.value = branch;
    _addItem(meal, branch, quantity: quantity);
    Get.snackbar(
      "تم الإضافة للسلة 🔥",
      "تمت إضافة ($quantity × ${meal.name}) إلى السلة.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.primary,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  void _addItem(MealModel meal, BranchModel branch, {int quantity = 1}) {
    final existingIndex = cartItems.indexWhere((item) => item.meal.id == meal.id);
    if (existingIndex >= 0) {
      cartItems[existingIndex].quantity += quantity;
      cartItems.refresh();
    } else {
      cartItems.add(
        CartItemModel(
          meal: meal,
          quantity: quantity,
          branchId: branch.id,
          branchName: branch.name,
        ),
      );
    }
  }

  void incrementQuantity(int index) {
    cartItems[index].quantity += 1;
    cartItems.refresh();
  }

  void decrementQuantity(int index) {
    if (cartItems[index].quantity > 1) {
      cartItems[index].quantity -= 1;
      cartItems.refresh();
    } else {
      removeItem(index);
    }
  }

  void removeItem(int index) {
    cartItems.removeAt(index);
    if (cartItems.isEmpty) {
      activeBranch.value = null;
    }
  }

  void clearCart() {
    cartItems.clear();
    activeBranch.value = null;
  }

  void _showRestrictionModal({
    required BuildContext context,
    required String title,
    required String message,
    required String actionText,
    required VoidCallback onAction,
  }) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppColors.secondaryLight,
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                'assets/images/icon.webp',
                width: 48,
                height: 48,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.info_outline, size: 40, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              message,
              style: const TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  actionText,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}

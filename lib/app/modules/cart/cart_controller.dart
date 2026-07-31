import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/cart_service.dart';
import '../../data/models/wallet_model.dart';
import '../../../core/theme/app_colors.dart';

class CartController extends GetxController {
  final CartService cartService = CartService.to;

  final selectedWallet = Rxn<WalletModel>();
  final streetAddressController = TextEditingController(text: "صنعاء - الحصبة - جوار جولة الساعة");
  final buildingNotesController = TextEditingController(text: "عمارة القرموشي - الدور الثاني");
  final driverNotesController = TextEditingController();

  final deliveryLat = 15.3785.obs;
  final deliveryLng = 44.2012.obs;
  final deliveryFee = 200.0;

  final isSubmitting = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (cartService.activeBranch.value != null &&
        cartService.activeBranch.value!.wallets.isNotEmpty) {
      selectedWallet.value = cartService.activeBranch.value!.wallets.first;
    }
  }

  bool get meetsMinimumOrder {
    final branch = cartService.activeBranch.value;
    if (branch == null) return true;
    return cartService.subtotal >= branch.minOrder;
  }

  double get grandTotal => cartService.subtotal + deliveryFee;

  void updateDeliveryLocation(double lat, double lng) {
    deliveryLat.value = lat;
    deliveryLng.value = lng;
  }

  void finalizeOrder() async {
    final branch = cartService.activeBranch.value;

    isSubmitting.value = true;
    await Future.delayed(const Duration(seconds: 1));
    isSubmitting.value = false;

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Column(
          children: [
            Icon(Icons.check_circle_rounded, color: AppColors.openGreen, size: 56),
            SizedBox(height: 10),
            Text(
              "تم تأكيد الطلب بنجاح! ",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "شكراً لطلبك من مطاعم القرموشي - فرع ${branch?.name ?? ''}.",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            const SizedBox(height: 8),
            Text(
              " موقع التوصيل المحدد: ${streetAddressController.text} (${buildingNotesController.text})",
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 4),
            Text(
              " الإحداثيات: ${deliveryLat.value.toStringAsFixed(4)}, ${deliveryLng.value.toStringAsFixed(4)}",
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              " طريقة الدفع: ${selectedWallet.value?.walletName ?? 'الدفع عند الاستلام'} (نقطة: ${selectedWallet.value?.pointNumber ?? '-'})",
              style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              " الإجمالي النهائي (مع التوصيل): ${grandTotal.toInt()} ريال",
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.openGreen),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              cartService.clearCart();
              Get.back(); // close dialog
              Get.offAllNamed('/home'); // back to home
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text("العودة للرئيسية", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'cart_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utiles.dart';
import '../../../core/widgets/real_map_engine.dart';
import '../../services/cart_service.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CartController());
    final cartService = CartService.to;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("سلة الطلبات والمدفوعات"),
        centerTitle: true,
        actions: [
          Obx(() {
            if (cartService.cartItems.isEmpty) return const SizedBox.shrink();
            return IconButton(
              icon: const Icon(Icons.delete_sweep_outlined,
                  color: AppColors.closedRed),
              tooltip: "تفراغ السلة",
              onPressed: () {
                Get.dialog(
                  AlertDialog(
                    title: const Text("تفريغ السلة"),
                    content: const Text(
                        "هل أنت تأكد من تفريغ كافة العناصر من السلة؟"),
                    actions: [
                      TextButton(
                          onPressed: () => Get.back(),
                          child: const Text("إلغاء")),
                      ElevatedButton(
                        onPressed: () {
                          cartService.clearCart();
                          Get.back();
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.closedRed),
                        child: const Text("تفراغ"),
                      ),
                    ],
                  ),
                );
              },
            );
          }),
        ],
      ),
      body: Obx(() {
        if (cartService.cartItems.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: AppColors.secondaryLight,
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    'assets/images/icon.webp',
                    width: 72,
                    height: 72,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.shopping_bag_outlined,
                        size: 64,
                        color: AppColors.primary),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "سلة الطلبات فارغة حالياً!",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary),
                ),
                const SizedBox(height: 8),
                const Text(
                  "تصفح الفروع وأطلب الفول والتميس والمأكولات المفضلة لديك",
                  style:
                      TextStyle(color: AppColors.textSecondary, fontSize: 13),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => Get.offAllNamed('/home'),
                  icon: const Icon(Icons.restaurant_menu),
                  label: const Text("استعرض الوجبات والفروع"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                  ),
                ),
              ],
            ),
          );
        }

        final activeBranch = cartService.activeBranch.value;

        return Column(
          children: [
            // Active Branch Indicator Header
            if (activeBranch != null)
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                color: AppColors.primaryLight,
                child: Row(
                  children: [
                    const Icon(Icons.storefront,
                        color: AppColors.primary, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "مطاعم القرموشي - ${activeBranch.name}",
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),

            // Cart Items List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: cartService.cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartService.cartItems[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          AppImage(
                            imagePath: item.meal.imageUrl,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            isMeal: true,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.meal.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "${item.meal.effectivePrice.toInt()} ريال x ${item.quantity}",
                                  style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12),
                                ),
                                Text(
                                  "الإجمالي: ${item.totalPrice.toInt()} ريال",
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Quantity Controls (+ / -)
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove, size: 16),
                                  onPressed: () =>
                                      cartService.decrementQuantity(index),
                                ),
                                Text(
                                  '${item.quantity}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.add, size: 16),
                                  onPressed: () =>
                                      cartService.incrementQuantity(index),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Checkout Footer Container
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, -3))
                ],
              ),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Payment Wallets Selection Dropdown
                    if (activeBranch != null &&
                        activeBranch.wallets.isNotEmpty) ...[
                      Row(
                        children: [
                          const Icon(Icons.account_balance_wallet_outlined,
                              color: AppColors.primary, size: 20),
                          const SizedBox(width: 6),
                          const Text("طريقة الدفع للمحفظة: ",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 13)),
                          const Spacer(),
                          Obx(() => DropdownButton<String>(
                                value: controller.selectedWallet.value?.id,
                                hint: const Text("اختر محفظة"),
                                underline: const SizedBox.shrink(),
                                items: activeBranch.wallets.map((w) {
                                  return DropdownMenuItem<String>(
                                    value: w.id,
                                    child: Text(w.walletName,
                                        style: const TextStyle(fontSize: 12)),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  if (val != null) {
                                    controller.selectedWallet.value =
                                        activeBranch.wallets
                                            .firstWhere((w) => w.id == val);
                                  }
                                },
                              )),
                        ],
                      ),
                      const Divider(),
                    ],

                    // Minimum Order Notice
                    if (activeBranch != null)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("الحد الأدنى لطلب الفرع:",
                              style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary)),
                          Text(
                            "${activeBranch.minOrder.toInt()} ريال",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: controller.meetsMinimumOrder
                                  ? AppColors.openGreen
                                  : AppColors.closedRed,
                            ),
                          ),
                        ],
                      ),

                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("إجمالي المشتريات:",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        Text(
                          "${cartService.subtotal.toInt()} ريال",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: Obx(() => ElevatedButton(
                            onPressed: controller.isSubmitting.value
                                ? null
                                : () {
                                    final branch =
                                        cartService.activeBranch.value;
                                    if (branch != null &&
                                        !controller.meetsMinimumOrder) {
                                      Get.snackbar(
                                        "تنبيه الحد الأدنى ⚠️",
                                        "الحد الأدنى للطلب لفرع ${branch.name} هو ${branch.minOrder.toInt()} ريال. أضف أطباقاً أخرى لتجاوز الحد الأدنى.",
                                        backgroundColor: Colors.amber,
                                      );
                                      return;
                                    }
                                    _showCheckoutLocationModal(context);
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            child: controller.isSubmitting.value
                                ? const CircularProgressIndicator(
                                    color: Colors.white)
                                : const Text(
                                    "تأكيد وتحديد موقع التوصيل ",
                                    style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  ),
                          )),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  void _showCheckoutLocationModal(BuildContext context) {
    final cartService = CartService.to;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.88,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Handle
              Center(
                child: Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Row(
                children: [
                  Icon(Icons.pin_drop_rounded,
                      color: AppColors.primary, size: 22),
                  SizedBox(width: 8),
                  Text(
                    "تحديد موقع التوصيل واستكمال الطلب ",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Embedded Real Map Engine in Picker Mode
              SizedBox(
                height: 180,
                width: double.infinity,
                child: RealMapEngine(
                  isPickerMode: true,
                  initialLat: controller.deliveryLat.value,
                  initialLng: controller.deliveryLng.value,
                  onPositionChanged: (pos) {
                    controller.updateDeliveryLocation(
                        pos.latitude, pos.longitude);
                  },
                ),
              ),
              const SizedBox(height: 14),

              // Form Inputs (Address & Building Notes)
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: controller.streetAddressController,
                        decoration: InputDecoration(
                          labelText: "اسم الشارع والحي (العنوان الرئيسي)",
                          prefixIcon: const Icon(Icons.location_city,
                              color: AppColors.primary),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: controller.buildingNotesController,
                        decoration: InputDecoration(
                          labelText: "اسم المبنى / رقم الشقة / معالم قريبة",
                          prefixIcon: const Icon(Icons.domain_rounded,
                              color: AppColors.primary),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: controller.driverNotesController,
                        decoration: InputDecoration(
                          labelText: "ملاحظات خاصة لسائق التوصيل (اختياري)",
                          prefixIcon: const Icon(Icons.note_alt_outlined,
                              color: AppColors.primary),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Order Summary Box
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.secondaryLight.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: AppColors.secondary.withOpacity(0.5)),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("مجموع الوجبات:",
                                    style: TextStyle(fontSize: 12)),
                                Text("${cartService.subtotal.toInt()} ريال",
                                    style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("رسوم التوصيل المباشر:",
                                    style: TextStyle(fontSize: 12)),
                                Text("${controller.deliveryFee.toInt()} ريال",
                                    style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                            const Divider(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("المبلغ الإجمالي المطلوب:",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold)),
                                Text(
                                  "${controller.grandTotal.toInt()} ريال",
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Final Order Submit Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: Obx(() => ElevatedButton(
                      onPressed: controller.isSubmitting.value
                          ? null
                          : () {
                              Get.back(); // close bottom sheet
                              controller.finalizeOrder();
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: controller.isSubmitting.value
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "تأكيد الشراء وإرسال الطلب 🚀",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                    )),
              ),
            ],
          ),
        );
      },
    );
  }
}

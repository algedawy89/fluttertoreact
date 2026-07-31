import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'auth_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utiles.dart';

class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AuthController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("تسجيل الدخول / إنشاء حساب"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.secondary, width: 3),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10)
                ],
              ),
              child: const AppImage(
                imagePath: 'assets/images/icon.webp',
                width: 70,
                height: 70,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "أهلاً بك في مطاعم القرموشي",
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary),
            ),
            const SizedBox(height: 6),
            const Text(
              "سجل دخولك لتتمكن من إضافة الوجبات والسلة والدفع الإلكتروني المباشر",
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: controller.nameController,
              decoration: InputDecoration(
                labelText: "الاسم الكامل",
                prefixIcon:
                    const Icon(Icons.person_outline, color: AppColors.primary),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller.phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "رقم الهاتف (لتأكيد المستخدم والتواصل)",
                prefixIcon:
                    const Icon(Icons.phone_outlined, color: AppColors.primary),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller.addressController,
              decoration: InputDecoration(
                labelText: "عنوان التوصيل المفضل",
                prefixIcon: const Icon(Icons.location_city_outlined,
                    color: AppColors.primary),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),

            // Branch Dropdown / Checkboxes Selector
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.storefront_rounded,
                          color: AppColors.primary, size: 20),
                      SizedBox(width: 8),
                      Text(
                        "اختر الفرع الرئيسي أو الفروع المفضلة ",
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Quick Primary Branch Dropdown
                  Obx(() {
                    if (controller.availableBranches.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    final currentSelected =
                        controller.selectedBranchIds.isNotEmpty
                            ? controller.selectedBranchIds.first
                            : controller.availableBranches.first.id;

                    return DropdownButtonFormField<String>(
                      value: controller.availableBranches
                              .any((b) => b.id == currentSelected)
                          ? currentSelected
                          : controller.availableBranches.first.id,
                      decoration: InputDecoration(
                        labelText: "الفرع الرئيسي (القائمة المنسدلة Dropdown)",
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                        fillColor: Colors.white,
                        filled: true,
                      ),
                      items: controller.availableBranches.map((branch) {
                        return DropdownMenuItem<String>(
                          value: branch.id,
                          child: Text(
                            "${branch.name} (${branch.governorate})",
                            style: const TextStyle(fontSize: 13),
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (val) => controller.selectSingleBranch(val),
                    );
                  }),

                  const SizedBox(height: 14),
                  const Text(
                    "أو حدد أكثر من فرع ترغب بالطلب منه (Checkboxes):",
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 8),

                  // Multiple Checkboxes List
                  Obx(() {
                    return Column(
                      children: controller.availableBranches.map((branch) {
                        final isChecked =
                            controller.selectedBranchIds.contains(branch.id);
                        return CheckboxListTile(
                          dense: true,
                          activeColor: AppColors.primary,
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            branch.name,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: isChecked
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                          subtitle: Text(
                            "${branch.address} • ${branch.governorate}",
                            style: const TextStyle(fontSize: 11),
                          ),
                          value: isChecked,
                          onChanged: (val) =>
                              controller.toggleBranch(branch.id),
                        );
                      }).toList(),
                    );
                  }),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Obx(() => SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : controller.submitLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "دخول وتشغيل الحساب",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

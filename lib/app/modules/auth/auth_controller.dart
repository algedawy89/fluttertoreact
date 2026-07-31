import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/branch_model.dart';
import '../../data/models/user_model.dart';
import '../../data/providers/dummy_data.dart';
import '../../services/auth_service.dart';

class AuthController extends GetxController {
  final nameController = TextEditingController(text: "أحمد القرموشي");
  final phoneController = TextEditingController(text: "771234567");
  final addressController = TextEditingController(text: "صنعاء - الحصبة");

  final isLoading = false.obs;
  final availableBranches = <BranchModel>[].obs;
  final selectedBranchIds = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadBranches();
  }

  void _loadBranches() {
    final branches = DummyData.branchesJson
        .map((json) => BranchModel.fromJson(json))
        .toList();
    availableBranches.assignAll(branches);
    if (branches.isNotEmpty) {
      selectedBranchIds.assignAll([branches.first.id]);
    }
  }

  void toggleBranch(String branchId) {
    if (selectedBranchIds.contains(branchId)) {
      if (selectedBranchIds.length > 1) {
        selectedBranchIds.remove(branchId);
      } else {
        Get.snackbar("تنبيه", "يجب اختيار فرع واحد على الأقل",
            backgroundColor: Colors.amber, colorText: Colors.black);
      }
    } else {
      selectedBranchIds.add(branchId);
    }
  }

  void selectSingleBranch(String? branchId) {
    if (branchId != null) {
      selectedBranchIds.assignAll([branchId]);
    }
  }

  void submitLogin() async {
    if (phoneController.text.isEmpty) {
      Get.snackbar("تنبيه", "يرجى أدخل رقم الهاتف للتأكيد",
          backgroundColor: Colors.amber, colorText: Colors.black);
      return;
    }

    if (selectedBranchIds.isEmpty) {
      Get.snackbar("تنبيه", "يرجى اختيار فرع واحد على الأقل",
          backgroundColor: Colors.amber, colorText: Colors.black);
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 600));
    isLoading.value = false;

    final primaryBranchId = selectedBranchIds.first;

    final user = UserModel(
      id: "usr_${DateTime.now().millisecondsSinceEpoch}",
      username: nameController.text.isEmpty ? "مستخدم جديد" : nameController.text,
      phone: phoneController.text,
      avatarUrl:
          "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200&auto=format&fit=crop&q=80",
      address: addressController.text,
      linkedBranchId: primaryBranchId,
    );

    AuthService.to.login(user);
    Get.back();
    Get.snackbar("تم تسجيل الدخول 🎉", "مرحباً بك مجدداً في مطاعم القرموشي!",
        backgroundColor: Colors.green, colorText: Colors.white);
  }
}


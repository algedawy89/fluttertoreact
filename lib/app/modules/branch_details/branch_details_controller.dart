import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/models/branch_model.dart';
import '../../data/models/review_model.dart';
import '../../services/auth_service.dart';

class BranchDetailsController extends GetxController {
  late BranchModel branch;
  final reviewsList = <ReviewModel>[].obs;

  final commentController = TextEditingController();
  final userRating = 5.0.obs;

  @override
  void onInit() {
    super.onInit();
    branch = Get.arguments as BranchModel;
    reviewsList.assignAll(branch.reviews);
  }

  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri uri = Uri.parse("tel:$phoneNumber");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      Get.snackbar("تنبيه", "تعذر إجراء الاتصال بالرقم $phoneNumber");
    }
  }

  Future<void> openWhatsApp(String phoneNumber) async {
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'\D'), '');
    final Uri uri = Uri.parse("https://wa.me/967$cleanPhone");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar("تنبيه", "تعذر فتح تطبيق الواتساب للرقم $phoneNumber");
    }
  }

  void addReview() {
    if (!AuthService.to.isLoggedIn) {
      Get.snackbar(
        "تنبيه 🔐",
        "يرجى تسجيل الدخول أولاً لتتمكن من إضافة تقييم للفرع.",
        backgroundColor: Colors.amber,
      );
      return;
    }

    if (commentController.text.trim().isEmpty) {
      Get.snackbar("تنبيه", "يرجى كتابة تعليق أو رأي أولاً");
      return;
    }

    final currentUser = AuthService.to.currentUser!;
    final newReview = ReviewModel(
      id: "rev_${DateTime.now().millisecondsSinceEpoch}",
      userId: currentUser.id,
      userName: currentUser.username,
      userAvatar: currentUser.avatarUrl,
      rating: userRating.value,
      comment: commentController.text,
      date:
          "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}",
      branchId: branch.id,
    );

    reviewsList.insert(0, newReview);
    commentController.clear();
    Get.snackbar(
      "شكراً لتقييمك! ",
      "تمت إضافة رأيك بخصوص فرع ${branch.name}",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
}

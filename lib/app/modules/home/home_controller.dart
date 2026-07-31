import 'package:get/get.dart';
import '../../data/models/banner_model.dart';
import '../../data/models/branch_model.dart';
import '../../data/providers/dummy_data.dart';
import '../../data/repositories/branch_repository.dart';

class HomeController extends GetxController {
  final BranchRepository _repository = BranchRepository();

  final banners = <BannerModel>[].obs;
  final branches = <BranchModel>[].obs;
  final filteredBranches = <BranchModel>[].obs;

  final isLoading = true.obs;
  final activeGovernorate = "الكل".obs;
  final currentCarouselIndex = 0.obs;

  final governorates = <String>[].obs;

  void _initGovernorates() {
    final setGovs = <String>{};
    for (var b in DummyData.branchesJson) {
      if (b['governorate'] != null && (b['governorate'] as String).isNotEmpty) {
        setGovs.add(b['governorate'] as String);
      }
    }
    governorates.assignAll(["الكل", ...setGovs]);
  }

  @override
  void onInit() {
    super.onInit();
    _initGovernorates();
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    try {
      isLoading.value = true;
      final results = await Future.wait([
        _repository.getBanners(),
        _repository.getBranches(),
      ]);

      banners.assignAll(results[0] as List<BannerModel>);
      branches.assignAll(results[1] as List<BranchModel>);
      filterByGovernorate(activeGovernorate.value);
    } catch (e) {
      Get.log("Error loading home data: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void filterByGovernorate(String gov) {
    activeGovernorate.value = gov;
    if (gov == "الكل") {
      filteredBranches.assignAll(branches);
    } else {
      filteredBranches.assignAll(
        branches.where((b) => b.governorate == gov).toList(),
      );
    }
  }

  void onBannerTap(BannerModel banner) {
    if (!banner.isClickable) return;

    if (banner.targetBranchId != null) {
      final targetBranch = branches.firstWhere(
        (b) => b.id == banner.targetBranchId,
        orElse: () => branches.first,
      );
      Get.toNamed('/branch-details', arguments: targetBranch);
    } else {
      Get.snackbar(
        banner.title,
        banner.subtitle,
        snackPosition: SnackPosition.TOP,
      );
    }
  }
}

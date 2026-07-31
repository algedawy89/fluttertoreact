import '../models/branch_model.dart';
import '../models/banner_model.dart';
import '../providers/dummy_data.dart';

class BranchRepository {
  Future<List<BranchModel>> getBranches() async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 300));
    return DummyData.branchesJson
        .map((json) => BranchModel.fromJson(json))
        .toList();
  }

  Future<BranchModel?> getBranchById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final json = DummyData.branchesJson.firstWhere(
      (element) => element['id'] == id,
      orElse: () => DummyData.branchesJson.first,
    );
    return BranchModel.fromJson(json);
  }

  Future<List<BannerModel>> getBanners() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return DummyData.bannersJson
        .map((json) => BannerModel.fromJson(json))
        .toList();
  }
}

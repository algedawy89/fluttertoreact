import '../models/meal_model.dart';
import '../models/category_model.dart';
import '../providers/dummy_data.dart';

class MealRepository {
  Future<List<CategoryModel>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return DummyData.categoriesJson
        .map((json) => CategoryModel.fromJson(json))
        .toList();
  }

  Future<List<MealModel>> getMealsByBranch(String branchId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final filtered = DummyData.mealsJson
        .where((element) => element['branchId'] == branchId)
        .toList();

    // If branch has no specific meals in dummy data, fallback to Hasaba meals for rich UI display
    if (filtered.isEmpty) {
      return DummyData.mealsJson
          .map((json) => MealModel.fromJson(json))
          .toList();
    }

    return filtered.map((json) => MealModel.fromJson(json)).toList();
  }

  Future<List<MealModel>> getAllMeals() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return DummyData.mealsJson
        .map((json) => MealModel.fromJson(json))
        .toList();
  }
}

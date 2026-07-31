import 'package:get/get.dart';
import '../../data/models/branch_model.dart';
import '../../data/models/meal_model.dart';
import '../../data/models/category_model.dart';
import '../../data/repositories/meal_repository.dart';

class MealsController extends GetxController {
  final MealRepository _mealRepository = MealRepository();

  late BranchModel branch;

  final categories = <CategoryModel>[].obs;
  final meals = <MealModel>[].obs;
  final filteredMeals = <MealModel>[].obs;

  final selectedCategory = "الكل".obs;
  final isLoading = true.obs;
  final onlyOffersFilter = false.obs;

  @override
  void onInit() {
    super.onInit();
    branch = Get.arguments as BranchModel;
    loadMealsData();
  }

  Future<void> loadMealsData() async {
    try {
      isLoading.value = true;
      final results = await Future.wait([
        _mealRepository.getCategories(),
        _mealRepository.getMealsByBranch(branch.id),
      ]);

      final allCats = results[0] as List<CategoryModel>;
      final branchMeals = results[1] as List<MealModel>;

      meals.assignAll(branchMeals);

      // Filter categories to only include those present in this branch's meals (+ 'الكل')
      final availableCatNames = branchMeals.where((m) => m.isVisible).map((m) => m.category).toSet();
      final availableCats = allCats.where((cat) {
        return cat.name == "الكل" || availableCatNames.contains(cat.name);
      }).toList();

      categories.assignAll(availableCats);
      applyFilter();
    } catch (e) {
      Get.log("Error loading meals: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void selectCategory(String categoryName) {
    selectedCategory.value = categoryName;
    print("the selected category is ${selectedCategory.value}");
    applyFilter();
  }

  void toggleOnlyOffers() {
    onlyOffersFilter.value = !onlyOffersFilter.value;
    applyFilter();
  }

  void applyFilter() {
    final catName = selectedCategory.value;
    final isOffers = onlyOffersFilter.value;

    filteredMeals.assignAll(
      meals.where((meal) {
        if (!meal.isVisible) return false;
        final matchesCategory = (catName == "الكل" || meal.category == catName);
        final matchesOffers = (!isOffers || meal.hasOffer);
        return matchesCategory && matchesOffers;
      }).toList(),
    );
  }
}

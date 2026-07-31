import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/meal_model.dart';
import '../../data/models/branch_model.dart';
import '../../data/providers/dummy_data.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utiles.dart';

enum SearchTarget { all, meals, branches }

class MealSearchDelegate extends SearchDelegate {
  final List<MealModel> allMeals =
      DummyData.mealsJson.map((json) => MealModel.fromJson(json)).toList();

  final List<BranchModel> allBranches =
      DummyData.branchesJson.map((json) => BranchModel.fromJson(json)).toList();

  bool onlyOffers = false;
  SearchTarget searchTarget = SearchTarget.all;

  @override
  String get searchFieldLabel => "ابحث عن وجبة أو فرع...";

  @override
  ThemeData appBarTheme(BuildContext context) {
    final theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        hintStyle: TextStyle(color: Colors.white70),
        border: InputBorder.none,
      ),
      
      textTheme: const TextTheme(
        bodyMedium: const TextStyle(
        fontFamily: 'Tajawal',
        fontSize:18,
        color: AppColors.textPrimary,
      ),
        titleLarge: TextStyle(
          fontFamily: 'Almarai',
          color: Colors.white, fontSize: 14),
        

      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      StatefulBuilder(
        builder: (context, setStateFilter) {
          return IconButton(
            icon: Icon(
              onlyOffers ? Icons.local_offer : Icons.local_offer_outlined,
              color: onlyOffers ? AppColors.secondary : Colors.white,
            ),
            tooltip: "العروض فقط",
            onPressed: () {
              setStateFilter(() {
                onlyOffers = !onlyOffers;
              });
              showSuggestions(context);
            },
          );
        },
      ),
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear, color: Colors.white),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back, color: Colors.white),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults(context);
  }

  Widget _buildSearchResults(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setStateTarget) {
        final q = query.trim().toLowerCase();

        final filteredMeals = (searchTarget == SearchTarget.branches)
            ? <MealModel>[]
            : allMeals.where((meal) {
                final matchesOffer = !onlyOffers || meal.hasOffer;
                if (q.isEmpty) return matchesOffer;

                final matchesQuery = meal.name.toLowerCase().contains(q) ||
                    meal.category.toLowerCase().contains(q) ||
                    meal.description.toLowerCase().contains(q);
                return matchesQuery && matchesOffer;
              }).toList();

        final filteredBranches = (searchTarget == SearchTarget.meals)
            ? <BranchModel>[]
            : allBranches.where((branch) {
                if (q.isEmpty) return true;
                return branch.name.toLowerCase().contains(q) ||
                    branch.address.toLowerCase().contains(q) ||
                    branch.governorate.toLowerCase().contains(q);
              }).toList();

        final hasNoResults = filteredMeals.isEmpty && filteredBranches.isEmpty;

        return Column(
          children: [
            // Search Target Filter Strip (الكل - وجبة - فرع)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              color: Colors.white,
              child: Row(
                children: [
                  const Text(
                    "تحديد البحث  ",
                    style: TextStyle(
                      fontSize: 12,
                                      // fontFamily: 'Almarai',
                                      fontFamily: 'Cairo',


                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  _buildTargetChip(
                    label: "الكل",
                    target: SearchTarget.all,
                    setStateTarget: setStateTarget,
                  ),
                  const SizedBox(width: 6),
                  _buildTargetChip(
                    label: "وجبة",
                    target: SearchTarget.meals,
                    setStateTarget: setStateTarget,
                  ),
                  const SizedBox(width: 6),
                  _buildTargetChip(
                    label: "فرع",
                    target: SearchTarget.branches,
                    setStateTarget: setStateTarget,
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // Search Results Body
            Expanded(
              child: hasNoResults
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.search_off_rounded,
                              size: 64, color: AppColors.textSecondary),
                          const SizedBox(height: 12),
                          Text(
                            "لم نجد نتائج مطابقة لـ \"$query\"",
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        if (filteredBranches.isNotEmpty) ...[
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 6),
                            child: Text(
                              "الفروع المطابقة ",
                              style: TextStyle(
                                fontSize: 15,
                                      fontFamily: 'Cairo',

                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          ...filteredBranches.map(
                            (b) => Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              child: ListTile(
                                leading: AppImage(
                                  imagePath: b.imageUrl,
                                  width: 48,
                                  height: 48,
                                  fit: BoxFit.cover,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                title: Text(b.name,
                                    style: const TextStyle(
                                      fontFamily: 'Almarai',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12)),
                                subtitle: Text(
                                    "${b.address} • ${b.governorate}",
                                    style: const TextStyle(
                                      fontFamily: 'Almarai',
                                      
                                      fontSize: 10)),
                                trailing: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: b.isOpen
                                        ? AppColors.openGreen.withOpacity(0.1)
                                        : AppColors.closedRed.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    b.isOpen ? "مفتوح" : "مغلق",
                                    style: TextStyle(
                                      color: b.isOpen
                                          ? AppColors.openGreen
                                          : AppColors.closedRed,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10,
                                      fontFamily: 'Almarai',

                                    ),
                                  ),
                                ),
                                onTap: () {
                                  close(context, null);
                                  Get.toNamed('/branch-details', arguments: b);
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (filteredMeals.isNotEmpty) ...[
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 6),
                            child: Text(
                              "الوجبات والأطباق ",
                              style: TextStyle(
                                fontSize: 15,
                                      fontFamily: 'Cairo',

                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          ...filteredMeals.map(
                            (meal) => Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              child: ListTile(
                                leading: AppImage(
                                  imagePath: meal.imageUrl,
                                  width: 50,
                                  height: 50,
                                  isMeal: true,
                                  fit: BoxFit.cover,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                title: Text(meal.name,
                                    style: const TextStyle(
                                      fontFamily: 'Almarai',

                                        fontWeight: FontWeight.bold,
                                        fontSize: 12)),
                                subtitle: Row(
                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children:[
                                    Text(
                                    "${meal.category} | ",
                                    style: const TextStyle(
                                      fontFamily: 'Cairo',
                                      
                                      fontSize: 9,color:AppColors.secondaryDark)),
                                  SizedBox(width: 4,),
                                    Text(
                                    "${meal.effectivePrice.toInt()} ريال",
                                    style: const TextStyle(
                                      // fontFamily: 'Almarai',
                                      fontFamily: 'Cairo',

                                      
                                      fontSize: 9,color:AppColors.primary)),

                                  ]
                                ) ,
                                trailing: meal.hasOffer
                                    ? Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: AppColors.secondary,
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          
                                          "خصم ${meal.discountPercentage}%",
                                          style: const TextStyle(
                                      fontFamily: 'Cairo',

                                              fontSize: 8,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black),
                                        ),
                                      )
                                    : const Icon(Icons.chevron_left_rounded),
                                onTap: () {
                                  close(context, null);
                                  final branch = allBranches.firstWhere(
                                    (b) => b.id == meal.branchId,
                                    orElse: () => allBranches.first,
                                  );
                                  Get.toNamed('/meals', arguments: branch);
                                },
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTargetChip({
    required String label,
    required SearchTarget target,
    required StateSetter setStateTarget,
  }) {
    final isSelected = searchTarget == target;
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 9,
                                      fontFamily: 'Cairo',

          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Colors.white : AppColors.primary,
        ),
      ),
      selected: isSelected,
      selectedColor: AppColors.primary,
      backgroundColor: Colors.grey.shade100,
      visualDensity: VisualDensity.compact,
      onSelected: (val) {
        if (val) {
          setStateTarget(() {
            searchTarget = target;
          });
        }
      },
    );
  }
}

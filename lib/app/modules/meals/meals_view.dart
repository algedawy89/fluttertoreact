import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'meals_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utiles.dart';
import '../../../core/widgets/custom_loading.dart';
import '../../services/cart_service.dart';
import '../../services/auth_service.dart';
import '../../data/models/meal_model.dart';
import '../search/meal_search_delegate.dart';

class MealsView extends GetView<MealsController> {
  const MealsView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(MealsController());
    final branch = controller.branch;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              branch.name,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 6,),
            Text(
              "الحد الأدنى للطلب: ${branch.minOrder.toInt()} ريال",
              style: const TextStyle(fontSize: 11, color: AppColors.secondary),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () => showSearch(
              context: context,
              delegate: MealSearchDelegate(),
            ),
          ),
          Obx(() {
            final cartCount = CartService.to.totalItemCount;
            return Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_bag_outlined, color: Colors.white),
                  onPressed: () => Get.toNamed('/cart'),
                ),
                if (cartCount > 0)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Text(
                        '$cartCount',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
      body: Column(
        children: [
          // Closed Branch / Guest Restriction Warning Strip if applicable
          _buildRestrictionNoticeStrip(context),

          // Categories Filter Scroll Bar
          _buildCategoryFilterBar(),

          // Discount / Offers Filter Toggle Strip
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() => 


                RichText(
            text: TextSpan(
              style: const TextStyle(fontFamily: 'Cairo', fontSize: 14, color: AppColors.textSecondary),
              
              children: [
                // TextSpan(text: "وجبات", style: const TextStyle(fontWeight: FontWeight.bold)),
                TextSpan(text: " ${controller.selectedCategory.value} ", style:  TextStyle( fontWeight: FontWeight.w600)),
               
               
                TextSpan(text: " ( ", style:  TextStyle(color:  AppColors.textPrimary, fontWeight: FontWeight.w600)),
                TextSpan(text: " ${controller.filteredMeals.length} ", style:  TextStyle(color:  AppColors.secondaryDark, fontWeight: FontWeight.w600)),
                TextSpan(text: " ) ", style:  TextStyle(color:  AppColors.textPrimary, fontWeight: FontWeight.w600)),
              

              ],
            ),
          ),
                
                // Text(
                //       " (${controller.selectedCategory.value}): ${controller.filteredMeals.length}",
                //       style: const TextStyle(
                //         fontSize: 14,
                //         fontWeight: FontWeight.bold,
                //         color: AppColors.textPrimary,
                //       ),
                //     )
                    
                    ),
                Obx(() => FilterChip(
                      label: Row(
                        children: [
                          Icon(
                            Icons.local_offer,
                            size: 14,
                            color: controller.onlyOffersFilter.value
                                ? Colors.white
                                : AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          const Text("العروض فقط "),
                        ],
                      ),
                      selected: controller.onlyOffersFilter.value,
                      selectedColor: AppColors.primary,
                      onSelected: (val) => controller.toggleOnlyOffers(),
                      labelStyle: TextStyle(
                        color: controller.onlyOffersFilter.value
                            ? Colors.white
                            : AppColors.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    )),
              ],
            ),
          ),

          // Meals List Body
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const CustomLoading(message: "جاري تحميل قائمة الوجبات والأطباق...");
              }

              if (controller.filteredMeals.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.restaurant_menu_outlined, size: 64, color: AppColors.textSecondary),
                      SizedBox(height: 12),
                      Text(
                        "لا توجد وجبات متوفرة في هذا القسم حالياً.",
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.55,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                ),
                itemCount: controller.filteredMeals.length,
                itemBuilder: (context, index) {
                  final meal = controller.filteredMeals[index];
                  return _buildMealItemCard(context, meal);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildRestrictionNoticeStrip(BuildContext context) {
    return Obx(() {
      final isClosed = !controller.branch.isOpen;
      final isGuest = !AuthService.to.isLoggedIn;

      if (!isClosed && !isGuest) return const SizedBox.shrink();

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        color: isClosed ? AppColors.closedRed.withOpacity(0.12) : AppColors.secondaryLight,
        child: Row(
          children: [
            Icon(
              isClosed ? Icons.lock_clock : Icons.person_off_rounded,
              color: isClosed ? AppColors.closedRed : AppColors.secondaryDark,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                isClosed
                    ? "ملاحظة: الفرع مغلق حالياً، يقتصر التطبيق على التصفح فقط دون إضافة للسلة."
                    : "تصفح كضيف: يرجى تسجيل الدخول لتفعيل الشراء والتفاعل مع السلة.",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isClosed ? AppColors.closedRed : AppColors.primaryDark,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  // Widget _buildCategoryFilterBar() {
  //   return Container(
  //     height: 50,
  //     color: Colors.white,
  //     child: Obx(() {
  //       return ListView.builder(
  //         scrollDirection: Axis.horizontal,
  //         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  //         itemCount: controller.categories.length,
  //         itemBuilder: (context, index) {
  //           final cat = controller.categories[index];
  //           print(cat.name);
  //           print(controller.selectedCategory.value);
  //           final isSelected = controller.selectedCategory.value == cat.name;

  //           return Padding(
  //             padding: const EdgeInsets.only(left: 8),
  //             child: AnimatedContainer(
  //               duration: const Duration(milliseconds: 250),
  //               child: InkWell(
  //                 onTap: () => controller.selectCategory(cat.name),
  //                 borderRadius: BorderRadius.circular(20),
  //                 child: Container(
  //                   padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
  //                   decoration: BoxDecoration(
  //                     color: isSelected ? AppColors.primary : Colors.grey.shade100,
  //                     borderRadius: BorderRadius.circular(20),
  //                     boxShadow: isSelected
  //                         ? [
  //                             BoxShadow(
  //                               color: AppColors.primary.withOpacity(0.3),
  //                               blurRadius: 6,
  //                               offset: const Offset(0, 3),
  //                             )
  //                           ]
  //                         : null,
  //                     border: isSelected
  //                         ? null
  //                         : Border.all(color: Colors.grey.shade300, width: 1),
  //                   ),
  //                   child: Row(
  //                     mainAxisSize: MainAxisSize.min,
  //                     children: [
  //                       if (isSelected) ...[
  //                         const Icon(Icons.check_circle, size: 14, color: Colors.white),
  //                         const SizedBox(width: 4),
  //                       ],
  //                       Text(
  //                         cat.name,
  //                         style: TextStyle(
  //                           fontSize: 13,
  //                           fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
  //                           color: isSelected ? Colors.white : AppColors.textPrimary,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           );
  //         },
  //       );
  //     }),
  //   );
  // }

Widget _buildCategoryFilterBar() {
  return Container(
    height: 50,
    color: Colors.white,
    child: Obx(() {
      // يراقب أي تغير في قائمة التصنيفات نفسها
      if (controller.categories.isEmpty) return const SizedBox.shrink();

      return ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: controller.categories.length,
        itemBuilder: (context, index) {
          final cat = controller.categories[index];

          // 💡 إحاطة كل عنصر بـ Obx لضمان الاستماع لتغير selectedCategory.value فوراً
          return Obx(() {
            final isSelected = controller.selectedCategory.value == cat.name;

            return Padding(
              padding: const EdgeInsets.only(left: 8),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                child: InkWell(
                  onTap: () => controller.selectCategory(cat.name),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.9),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              )
                            ]
                          : null,
                      border: isSelected
                          ? null
                          : Border.all(color: Colors.grey.shade300, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isSelected) ...[
                          Icon(Icons.check_circle, size: 14, color:isSelected?AppColors.secondaryDark: Colors.white),
                          const SizedBox(width: 4),
                        ],
    if (cat.iconPath!=null&&cat.iconPath!.isNotEmpty)
Image(image: AssetImage(cat.iconPath!),colorBlendMode: BlendMode.srcIn,color: isSelected?Colors.white:AppColors.primary,height: 20,width:20,),
SizedBox(width: 4,),
                       
                        Text(
                          cat.name,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                            color: isSelected ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          });
        },
      );
    }),
  );
}
  Widget _buildMealItemCard(BuildContext context, MealModel meal) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => _showMealDetailsBottomSheet(context, meal),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with Discount Tag
            Stack(
              children: [
                AppImage(
                  imagePath: meal.imageUrl,
                  height: 110,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  isMeal: true,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                ),
                if (meal.hasOffer)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.secondary,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
                      ),
                      child: Text(
                        "خصم ${meal.discountPercentage}% 🔥",
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            // Content Body
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meal.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                      softWrap: true,
                      maxLines: 2,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      meal.description,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.textSecondary,
                      ),
                      softWrap: true,
                      maxLines: 3,
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (meal.hasOffer)
                                Text(
                                  "${meal.price.toInt()} ريال",
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerRight,
                                child: Text(
                                  "${meal.effectivePrice.toInt()} ريال",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 4),
                        // Add Button (Trigger details modal / cart addition)
                        SizedBox(
                          width: 36,
                          height: 36,
                          child: ElevatedButton(
                            onPressed: () => _showMealDetailsBottomSheet(context, meal),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(36, 36),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Icon(Icons.add, size: 20),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMealDetailsBottomSheet(BuildContext context, MealModel meal) {
    final quantity = 1.obs;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Handle bar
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
              const SizedBox(height: 16),

              // Meal Image with Discount Badge
              Stack(
                children: [
                  AppImage(
                    imagePath: meal.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    isMeal: true,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  if (meal.hasOffer)
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
                        ),
                        child: Text(
                          "خصم ${meal.discountPercentage}% 🔥",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),

              // Meal Name (softWrap)
              Text(
                meal.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                softWrap: true,
              ),
              const SizedBox(height: 6),

              // Category Tag
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  meal.category,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Meal Description (softWrap multiline)
              Text(
                meal.description,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
                softWrap: true,
              ),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 8),

              // Quantity Selector & Price Calculation Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "حدد الكمية المطلوب إضافتها:",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (quantity.value > 1) quantity.value--;
                        },
                        icon: const Icon(Icons.remove_circle_outline, color: AppColors.primary, size: 28),
                      ),
                      Obx(() => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${quantity.value}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          )),
                      IconButton(
                        onPressed: () {
                          quantity.value++;
                        },
                        icon: const Icon(Icons.add_circle_outline, color: AppColors.primary, size: 28),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Total Price & Add to Cart Button Row
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "المبلغ الإجمالي:",
                          style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                        ),
                        Obx(() => Text(
                              "${(meal.effectivePrice * quantity.value).toInt()} ريال",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            )),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Get.back();
                        CartService.to.addToCart(
                          meal,
                          controller.branch,
                          context,
                          quantity: quantity.value,
                        );
                      },
                      icon: const Icon(Icons.add_shopping_cart, color: Colors.white, size: 18),
                      label: const Text(
                        "إضافة للسلة",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
}

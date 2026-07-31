import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'home_controller.dart';
import '../../services/auth_service.dart';
import '../../services/cart_service.dart';
import '../search/meal_search_delegate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utiles.dart';
import '../../../core/widgets/custom_loading.dart';
import '../../../core/widgets/error_fallback.dart';
import '../../data/models/banner_model.dart';
import '../../data/models/branch_model.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: _buildDrawer(context),
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(4),
              child: const AppImage(
                imagePath: 'assets/images/icon.webp',
                width: 30,
                height: 30,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "مطاعم القرموشي",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    softWrap: true,
                  ),
                  SizedBox(height: 4,),
                  Text(
                    "الفول الجرة والتميس ",
                    style: TextStyle(
                      color: AppColors.secondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                    softWrap: true,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          // Search delegate trigger
          IconButton(
            icon: const Icon(Icons.search_rounded, color: Colors.white),
            tooltip: "بحث عن وجبة أو فرع",
            onPressed: () => showSearch(
              context: context,
              delegate: MealSearchDelegate(),
            ),
          ),

          // Cart Button with Counter Badge
          Obx(() {
            final cartCount = CartService.to.totalItemCount;
            return Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_bag_outlined,
                      color: Colors.white),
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
          const SizedBox(width: 6),

        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const CustomLoading(
              message: "جاري تحميل فروع مطاعم القرموشي...");
        }

        if (controller.branches.isEmpty) {
          return ErrorFallback(
            onRetry: () => controller.loadHomeData(),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.loadHomeData,
          color: AppColors.primary,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Carousel Banners
                _buildCarouselBanner(context),

                const SizedBox(height: 16),

                // Governorate Filter Chips Header
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "المحافظة ",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                _buildGovernorateFilterChips(),

                const SizedBox(height: 20),

                // Branches Section Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "فروع مطاعم القرموشي ",
                        style: TextStyle(
                          fontSize: 15,
                          fontFamily: 'Almarai',
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      Obx(() => Text(
                            "${controller.filteredBranches.length} فروع",
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                          // fontFamily: 'tajawal',

                            ),
                          )),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Branches List Cards
                Obx(() {
                  if (controller.filteredBranches.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Center(
                        child: Text(
                          "لا توجد فروع مسجلة في هذه المحافظة حالياً.",
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: controller.filteredBranches.length,
                    itemBuilder: (context, index) {
                      final branch = controller.filteredBranches[index];
                      return _buildBranchCard(context, branch);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Obx(() {
        final isLoggedIn = AuthService.to.isLoggedIn;
        return Column(
          children: [
            // Drawer Header
            Container(
              padding: const EdgeInsets.only(top: 60, bottom: 20, left: 20, right: 20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.secondaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(color: AppColors.secondary, width: 3),
                      boxShadow: const [
                        BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(
                        "assets/images/me.jpg",
                        fit: BoxFit.cover,
                        width: 70,
                        height: 70,
                      ),
                    ),

                    // Icon(
                    //   isLoggedIn ? Icons.person_rounded : Icons.person_outline_rounded,
                    //   size: 40,
                    //   color: AppColors.primary,
                    // ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isLoggedIn ? "مرحباً، ابراهيم" : "مرحباً بك، زائر",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isLoggedIn ? "عضو مسجل" : "سجل الدخول للمزيد من المزايا",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 10),

            // Drawer Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildDrawerItem(
                    icon: Icons.map_outlined,
                    title: "اماكننا",
                    onTap: () {
                      Get.back();
                      Get.toNamed('/map');
                    },
                  ),


                  
                  if (isLoggedIn) ...[




                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Divider(color: Colors.black12, thickness: 1),
                    ),


 // Cart Button with Counter Badge
          Obx(() {
            final cartCount = CartService.to.totalItemCount;
            return Stack(
              alignment: Alignment.center,
              children: [
                _buildDrawerItem(
                      icon: Icons.shopping_cart_rounded,
                      title: "السلة",
                      iconColor: AppColors.primary,
                      onTap: () {Get.toNamed('/cart');},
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
                    
                    _buildDrawerItem(
                      icon: Icons.favorite_border_rounded,
                      title: "المفضلات",
                      iconColor: AppColors.secondaryDark,
                      onTap: () {},
                    ),

                    _buildDrawerItem(
                      icon: Icons.receipt_long_rounded,
                      title: "طلباتي",
                      onTap: () {},
                    ),
                    _buildDrawerItem(
                      icon: Icons.account_balance_wallet_outlined,
                      title: "رصيدي",
                      onTap: () {},
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Divider(color: Colors.black12, thickness: 1),
                    ),
                    _buildDrawerItem(
                      icon: Icons.settings_outlined,
                      title: "الإعدادات",
                      iconColor: Colors.grey.shade700,
                      onTap: () {},
                    ),
                  ],
                ],
              ),
            ),

            // Floating Logout/Login Button at Bottom
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -5))
                ],
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: SafeArea(
                top: false,
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      AuthService.to.toggleAuthMode();
                      Get.back();
                    },
                    icon: Icon(
                      isLoggedIn ? Icons.logout_rounded : Icons.login_rounded,
                      color: isLoggedIn ? Colors.red : Colors.white,
                    ),
                    label: Text(
                      isLoggedIn ? "تسجيل الخروج" : "تسجيل الدخول / حساب جديد",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: isLoggedIn ? Colors.red : Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isLoggedIn ? Colors.red.withOpacity(0.1) : AppColors.primary,
                      elevation: isLoggedIn ? 0 : 4,
                      shadowColor: AppColors.primary.withOpacity(0.4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: isLoggedIn ? const BorderSide(color: Colors.red, width: 1.5) : BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color iconColor = AppColors.primary,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textPrimary),
        ),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
        onTap: onTap,
        splashColor: AppColors.primaryLight.withOpacity(0.3),
      ),
    );
  }

  Widget _buildCarouselBanner(BuildContext context) {
    if (controller.banners.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: controller.banners.length,
          options: CarouselOptions(
            height: 180,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            enlargeCenterPage: true,
            viewportFraction: 0.9,
            onPageChanged: (index, reason) {
              controller.currentCarouselIndex.value = index;
            },
          ),
          itemBuilder: (context, index, realIndex) {
            final banner = controller.banners[index];
            return _buildBannerCard(context, banner);
          },
        ),
        const SizedBox(height: 8),
        Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: controller.banners.asMap().entries.map((entry) {
                return Container(
                  width: controller.currentCarouselIndex.value == entry.key
                      ? 20
                      : 7,
                  height: 7,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: controller.currentCarouselIndex.value == entry.key
                        ? AppColors.primary
                        : Colors.grey.shade300,
                  ),
                );
              }).toList(),
            )),
      ],
    );
  }

  Widget _buildBannerCard(BuildContext context, BannerModel banner) {
    return GestureDetector(
      onTap: () => controller.onBannerTap(banner),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Banner Media Image / Content Background
              if (banner.mediaUrl.isNotEmpty)
                AppImage(
                  imagePath: banner.mediaUrl,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                )
              else
                Container(
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                  ),
                ),

              // Gradient Dark Overlay for text legibility
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.75),
                      Colors.transparent,
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),

              // Type Badge (Video / Image / Text indicator)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        banner.type == BannerType.video
                            ? Icons.play_circle_fill
                            : banner.type == BannerType.image
                                ? Icons.image
                                : Icons.article,
                        color: AppColors.secondary,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        banner.type == BannerType.video
                            ? "فيديو"
                            : banner.type == BannerType.image
                                ? "إعلان"
                                : "خبر",
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),

              // Text Content & Action Button
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      banner.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      banner.subtitle,
                      style: const TextStyle(
                        color: AppColors.secondary,
                        fontSize: 10,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGovernorateFilterChips() {
    return SizedBox(
      height: 29,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 0),
        itemCount: controller.governorates.length,
        itemBuilder: (context, index) {
          final gov = controller.governorates[index];
          return Obx(() {
            final isSelected = controller.activeGovernorate.value == gov;
            return Padding(
              padding: const EdgeInsets.only(left: 6),
              child: Center(
                
                child: ChoiceChip(
                  
                  // padding: EdgeInsets.symmetric(vertical: 0,horizontal: 1),
                  label: Text(gov),
                  selected: isSelected,
                  selectedColor: AppColors.primary,
                  backgroundColor: Colors.white,
                  checkmarkColor: AppColors.secondary,
                  
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textPrimary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 10,
                    
                  ),
                  onSelected: (selected) {
                    if (selected) controller.filterByGovernorate(gov);
                  },
                ),
              ),
            );
          });
        },
      ),
    );
  }

  Widget _buildBranchCard(BuildContext context, BranchModel branch) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => Get.toNamed('/branch-details', arguments: branch),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Branch Image with Open/Closed Badge overlay
            Stack(
              children: [
                AppImage(
                  imagePath: branch.imageUrl,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                ),

                // Gradient Overlay
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black54, Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                ),

                // Status Badge (مفتوح / مغلق)
                Positioned(
                  top: 0,
                  right: -4,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: branch.isOpen
                          ? AppColors.openGreen
                          : AppColors.closedRed,
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: const [
                        BoxShadow(color: Colors.black26, blurRadius: 10)
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          branch.isOpen ? Icons.check_circle : Icons.cancel,
                          color: Colors.white,
                          size: 13,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          branch.isOpen ? "مفتوح الان" : "مغلق حالياً",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Rating Badge
                Positioned(
                  bottom: 10,
                  left: 12,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star,
                            color: AppColors.secondary, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          '${branch.rating}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Branch Details Body
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    branch.name,
                    style: const TextStyle(
                      fontSize: 16,
                      // fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.location_on_outlined,
                          color: AppColors.primary, size: 16),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          branch.address,
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.textSecondary,
                          ),
                          softWrap: true,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.info_outline,
                          color: AppColors.secondaryDark, size: 16),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          branch.description,
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                          softWrap: true,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton.icon(
                          onPressed: () =>
                              Get.toNamed('/branch-details', arguments: branch),
                          icon: const Icon(Icons.info_rounded, size: 16),
                          label: const Text(
                            "تفاصيل الفرع والخريطة",
                            softWrap: true,
                          ),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 4, vertical: 8),
                            textStyle: const TextStyle(
                              fontFamily: 'Cairo',
                                fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      ElevatedButton.icon(
                        onPressed: () =>
                            Get.toNamed('/meals', arguments: branch),
                        icon: const Icon(Icons.restaurant_menu, size: 15,color: AppColors.secondaryDark,),
                        label: const Text("الوجبات"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 0),
                          textStyle: const TextStyle(
                            fontFamily: 'Almarai',
                              fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'branch_details_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utiles.dart';
import '../../../core/widgets/custom_map.dart';
import '../../data/models/wallet_model.dart';
import '../../data/models/branch_model.dart';

class BranchDetailsView extends GetView<BranchDetailsController> {
  const BranchDetailsView({super.key});

  Color _parseHexColor(String hexString) {
    try {
      final buffer = StringBuffer();
      if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
      buffer.write(hexString.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return AppColors.primary;
    }
  }

  void _showImageDialog(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.zero,
          child: Stack(
            fit: StackFit.expand,
            children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(color: Colors.black87),
              ),
              InteractiveViewer(
                panEnabled: true,
                minScale: 0.5,
                maxScale: 4,
                child: Center(
                  child: Hero(
                    tag: 'branch_image',
                    child: AppImage(
                      imagePath: imageUrl,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 40,
                right: 20,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 32),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Get.put(BranchDetailsController());
    final branch = controller.branch;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Soft light background
      bottomNavigationBar: _buildBottomNavigationBar(branch),
      body: CustomScrollView(
        slivers: [
          // Sliver Header with Cover Photo
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            backgroundColor: AppColors.primary,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              titlePadding: const EdgeInsets.only(right: 16, left: 16, bottom: 16),
              title: Text(
                branch.name,
                
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  shadows: [Shadow(color: Colors.black87, blurRadius: 6)],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'branch_image',
                    child: AppImage(
                      imagePath: branch.imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                  IgnorePointer(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.6),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _showImageDialog(context, branch.imageUrl),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 50,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: branch.isOpen ? AppColors.openGreen : AppColors.closedRed,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            branch.isOpen ? Icons.check_circle : Icons.cancel,
                            color: Colors.white,
                            size: 14,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            branch.isOpen ? "مفتوح الآن" : "مغلق حالياً",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 50,
                    right: 16,
                    child: GestureDetector(
                      onTap: () => _showImageDialog(context, branch.imageUrl),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.zoom_out_map,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMainInfoCard(branch),
                  const SizedBox(height: 16),
                  _buildGovernorateCard(branch),
                  const SizedBox(height: 24),
                  _buildSectionTitle("المحافظ المرتبطة بالفرع للدفع الإلكتروني"),
                  _buildWalletsSection(branch),
                  const SizedBox(height: 24),
                  _buildSectionTitle("أرقام التواصل والتواجد"),
                  _buildPhonesSection(branch),
                  const SizedBox(height: 24),
                  _buildSectionTitle("موقع الفرع على الخريطة المخصصة"),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: CustomMapWidget(
                      branchName: branch.name,
                      address: branch.address,
                      latitude: branch.latitude,
                      longitude: branch.longitude,
                      branch: branch,
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildReviewsSection(context),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar(BranchModel branch) {
    return Container(
      padding: const EdgeInsets.all(16).copyWith(bottom: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2)),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton.icon(
          onPressed: () => Get.toNamed('/meals', arguments: branch),
          icon: const Icon(Icons.restaurant_menu, size: 24, color: AppColors.secondaryDark,),
          label: const Text(
            "تصفح وجبات وأطباق هذا الفرع",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildMainInfoCard(BranchModel branch) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
          const BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Branch Name Header
          Center(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.secondaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.storefront_rounded, color: Colors.white, size: 28),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      branch.name,
                      style: const TextStyle(
                        fontSize: 12,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 0.5,
                        shadows: [Shadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Location and Description
          _buildInfoRow(Icons.location_on, "العنوان", branch.address),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(height: 1, color: Colors.black12),
          ),
          _buildInfoRow(Icons.info_outline, "الوصف", branch.description, color: AppColors.secondaryDark),
          
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 18),
            child: Divider(height: 1, color: Colors.black12),
          ),
          _buildInfoRow(branch.isOpen ? Icons.check_circle : Icons.cancel, "حالة الفرع", branch.isOpen ? "مفتوح" : "مغلق", color: branch.isOpen ? AppColors.primary:Colors.red,isOpen: branch.isOpen,isState: true),
          
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 18),
            child: Divider(height: 1, color: Colors.black12),
          ),
          
          // Working Hours Section
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.access_time_filled, color: AppColors.primary, size: 24),
              ),
              const SizedBox(width: 5),
              const Text(
                "أوقات الدوام",
                style: TextStyle(
                  fontSize: 13,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.secondaryLight.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.secondary.withOpacity(0.5)),
                ),
                child: const Text(
                  "يـومـيــاً",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildTimeBox(
                  icon: Icons.wb_sunny_rounded,
                  color: Colors.orange.shade400,
                  title: "الفترة الصباحية",
                  time: branch.morningHours,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTimeBox(
                  icon: Icons.nights_stay_rounded,
                  color: Colors.indigo,
                  title: "الفترة المسائية",
                  time: branch.eveningHours,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimeBox({required IconData icon, required Color color, required String title, required String time}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.15), width: 1.5),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color),
          ),
          const SizedBox(height: 6),
          Text(
            time,
            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String title, String content,{bool isOpen=false,bool isState=false,Color color = AppColors.primary}) {
    


   
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: AppColors.textSecondary),
              
              children: [
                TextSpan(text: "$title: ", style: const TextStyle(fontWeight: FontWeight.bold)),
                TextSpan(text: content, style:  TextStyle(color:(isState&&isOpen) ? Colors.green :(!isState&&!isOpen) ? AppColors.textPrimary: Colors.red, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGovernorateCard(BranchModel branch) {
    return _buildCardWrapper(
      padding: EdgeInsets.zero,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: AppColors.primaryLight.withOpacity(0.9),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.map_outlined, color: AppColors.primary),
        ),
        title: const Text(
          "المحافظة والمنطقة",
          style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        subtitle: Text(
          branch.governorate,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildWalletsSection(BranchModel branch) {
    if (branch.wallets.isEmpty) {
      return const Text("لا توجد محافظ إلكترونية مسجلة لهذا الفرع حالياً.",
          style: TextStyle(color: AppColors.textSecondary));
    }
    return Column(
      children: branch.wallets.map((wallet) => _buildWalletTile(wallet)).toList(),
    );
  }

  Widget _buildWalletTile(WalletModel wallet) {
    final hexColor = _parseHexColor(wallet.hexColor);

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: hexColor.withOpacity(0.3), width: 1.5),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: hexColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          // padding: const EdgeInsets.all(8),
          child: AppImage(
            imagePath: wallet.logoUrl,
            fit: BoxFit.fill,
          ),
        ),
        title: Text(
          wallet.walletName,
          style:  TextStyle(
            color: hexColor,
            fontWeight: FontWeight.bold, fontSize: 12),
        ),
        subtitle: Text(
          "رقم النقطة: ${wallet.pointNumber}",
          style: TextStyle(
               fontWeight: FontWeight.w600, fontSize: 10),
        ),
        trailing: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: hexColor,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, size: 18, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildPhonesSection(BranchModel branch) {
    return Column(
      children: branch.phones.map(
        (phone) => _buildCardWrapper(
          padding: EdgeInsets.zero,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            leading: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: (phone.isWhatsApp ? Colors.green : AppColors.primary).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                phone.isWhatsApp ? Icons.chat : Icons.phone_forwarded,
                color: phone.isWhatsApp ? Colors.green : AppColors.primary,
              ),
            ),
            title: Text(
              phone.number,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1),
            ),
            subtitle: Text(
              phone.isWhatsApp ? "متاح واتساب ورسائل " : "هاتف الفرع المباشر",
              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (phone.isWhatsApp)
                  IconButton(
                    icon: const Icon(Icons.message, color: Colors.green),
                    onPressed: () => controller.openWhatsApp(phone.number),
                  ),
                IconButton(
                  icon: const Icon(Icons.call, color: AppColors.primary),
                  onPressed: () => controller.makePhoneCall(phone.number),
                ),
              ],
            ),
          ),
        ),
      ).toList(),
    );
  }

  Widget _buildReviewsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "آراء وتقييمات العملاء ",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            Obx(() => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "${controller.reviewsList.length} تقييم",
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            )),
          ],
        ),
        const SizedBox(height: 16),

        // Add Review Form for Registered Users
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.secondary.withOpacity(0.5)),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "أضف رأيك في هذا الفرع ",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text("تقييمك: ", style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                  Obx(() => Row(
                        children: List.generate(5, (index) {
                          final ratingValue = index + 1.0;
                          return GestureDetector(
                            onTap: () {
                              controller.userRating.value = ratingValue;
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2),
                              child: Icon(
                                index < controller.userRating.value ? Icons.star_rounded : Icons.star_border_rounded,
                                color: AppColors.primary,
                                size: 30,
                              ),
                            ),
                          );
                        }),
                      )),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller.commentController,
                decoration: InputDecoration(
                  hintText: "اكتب تعليقك وتجربتك هنا...",
                  hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
                  fillColor: const Color(0xFFF5F6F8),
                  filled: true,
                  contentPadding: const EdgeInsets.all(12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: ElevatedButton.icon(
                  onPressed: controller.addReview,
                  icon: const Icon(Icons.send_rounded, size: 18, color: AppColors.secondaryDark,),
                  label: const Text("نشر التقييم", style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12, color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Reviews List
        Obx(() {
          if (controller.reviewsList.isEmpty) {
            return Container(
              padding: const EdgeInsets.all(24),
              alignment: Alignment.center,
              child: const Column(
                children: [
                  Icon(Icons.rate_review_outlined, size: 48, color: Colors.grey),
                  SizedBox(height: 8),
                  Text(
                    "لا توجد تقييمات سابقة لهذا الفرع. كن أول من يقيّم!",
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return Column(
            children: controller.reviewsList.map((review) {
              return _buildCardWrapper(
                margin: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      backgroundImage: NetworkImage(review.userAvatar),
                      radius: 24,
                      backgroundColor: AppColors.primaryLight,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                review.userName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.secondaryLight.withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.star_rounded, color: AppColors.secondaryDark, size: 16),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${review.rating}',
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            review.date,
                            style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            review.comment,
                            style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.4),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          );
        }),
      ],
    );
  }

  Widget _buildCardWrapper({required Widget child, EdgeInsetsGeometry? padding, EdgeInsetsGeometry? margin}) {
    return Container(
      margin: margin,
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))
        ],
      ),
      child: child,
    );
  }
}

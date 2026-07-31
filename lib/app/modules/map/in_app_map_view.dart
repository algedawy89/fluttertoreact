import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utiles.dart';
import '../../../core/widgets/real_map_engine.dart';
import '../../data/models/branch_model.dart';
import '../../data/providers/dummy_data.dart';

class InAppMapView extends StatefulWidget {
  const InAppMapView({super.key});

  @override
  State<InAppMapView> createState() => _InAppMapViewState();
}

class _InAppMapViewState extends State<InAppMapView> {
  late List<BranchModel> allBranches;
  late List<BranchModel> displayedBranches;
  BranchModel? selectedBranch;
  String selectedGov = "الكل";

  final double userLat = 15.3785;
  final double userLng = 44.2012;

  @override
  void initState() {
    super.initState();
    allBranches = DummyData.branchesJson
        .map((json) => BranchModel.fromJson(json))
        .toList();
    displayedBranches = List.from(allBranches);

    if (Get.arguments != null && Get.arguments is BranchModel) {
      final passedBranch = Get.arguments as BranchModel;
      selectedBranch = allBranches.firstWhere((b) => b.id == passedBranch.id,
          orElse: () => allBranches.first);
      selectedGov = selectedBranch!.governorate;
      displayedBranches =
          allBranches.where((b) => b.governorate == selectedGov).toList();
    } else if (allBranches.isNotEmpty) {
      selectedBranch = allBranches.first;
    }
  }

  void _filterByGov(String gov) {
    setState(() {
      selectedGov = gov;
      if (gov == "الكل") {
        displayedBranches = List.from(allBranches);
      } else {
        displayedBranches =
            allBranches.where((b) => b.governorate == gov).toList();
      }
      if (displayedBranches.isNotEmpty &&
          !displayedBranches.contains(selectedBranch)) {
        selectedBranch = displayedBranches.first;
      }
    });
  }

  void _selectNearestBranch() {
    if (allBranches.isEmpty) return;
    BranchModel nearest = allBranches.first;
    double minDiff = 999.0;
    for (var b in allBranches) {
      final diff = (b.latitude - userLat).abs() + (b.longitude - userLng).abs();
      if (diff < minDiff) {
        minDiff = diff;
        nearest = b;
      }
    }
    setState(() {
      selectedBranch = nearest;
      selectedGov = "الكل";
      displayedBranches = List.from(allBranches);
    });

    Get.snackbar(
      "أقرب فرع لك ",
      "تم تحديد (${nearest.name}) كأقرب فرع لموقعك الحالي.",
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.primary,
      colorText: Colors.white,
    );
  }

  String _calculateSimulatedDistance(BranchModel b) {
    final diff =
        ((b.latitude - userLat).abs() + (b.longitude - userLng).abs()) * 111.0;
    if (diff < 1.0) return "على بُعد 800 متر من موقعك";
    return "على بُعد ${diff.toStringAsFixed(1)} كم من موقعك";
  }

  @override
  Widget build(BuildContext context) {
    final govs = ["الكل", "أمانة العاصمة - صنعاء", "محافظة اب"];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          "خريطة فروع القرموشي الحقيقية ",
          style: TextStyle(
              color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location, color: AppColors.secondary),
            tooltip: "أقرب فرع لك",
            onPressed: _selectNearestBranch,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Real OSM Map Engine Layer
          Positioned.fill(
            child: RealMapEngine(
              initialLat: selectedBranch?.latitude ?? userLat,
              initialLng: selectedBranch?.longitude ?? userLng,
              branches: displayedBranches,
              selectedBranch: selectedBranch,
              onBranchSelected: (b) {
                setState(() {
                  selectedBranch = b;
                });
              },
            ),
          ),

          // Governorate Filter Bar (Top overlay)
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 6)
                ],
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: govs.map((gov) {
                    final isSel = selectedGov == gov;
                    return Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: ChoiceChip(
                        label: Text(
                          gov,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight:
                                isSel ? FontWeight.bold : FontWeight.normal,
                            color: isSel ? Colors.white : AppColors.primary,
                          ),
                        ),
                        selected: isSel,
                        selectedColor: AppColors.primary,
                        backgroundColor: Colors.grey.shade100,
                        onSelected: (val) {
                          if (val) _filterByGov(gov);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),

          // Selected Branch Interactive Bottom Card
          if (selectedBranch != null)
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppImage(
                            imagePath: selectedBranch!.imageUrl,
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  selectedBranch!.name,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                  softWrap: true,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  selectedBranch!.address,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                  softWrap: true,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.near_me,
                                      size: 13,
                                      color: AppColors.primary,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      _calculateSimulatedDistance(
                                          selectedBranch!),
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Divider(height: 1),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                Get.toNamed('/branch-details',
                                    arguments: selectedBranch);
                              },
                              icon: const Icon(Icons.info_outline, size: 16),
                              label: const Text("التفاصيل والتقييمات"),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.primary,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                textStyle: const TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Get.toNamed('/meals',
                                    arguments: selectedBranch);
                              },
                              icon: const Icon(Icons.restaurant_menu, size: 16),
                              label: const Text("قائمة الوجبات"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                textStyle: const TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

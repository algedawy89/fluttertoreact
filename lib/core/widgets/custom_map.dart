import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../theme/app_colors.dart';
import '../../app/data/models/branch_model.dart';

class CustomMapWidget extends StatelessWidget {
  final String branchName;
  final String address;
  final double latitude;
  final double longitude;
  final BranchModel? branch;

  const CustomMapWidget({
    super.key,
    required this.branchName,
    required this.address,
    required this.latitude,
    required this.longitude,
    this.branch,
  });

  Future<void> _openExternalMap() async {
    final String googleMapsUrl =
        "https://www.google.com/maps/search/?api=1&query=$latitude,$longitude";
    final Uri uri = Uri.parse(googleMapsUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _openInAppMap() {
    Get.toNamed('/map', arguments: branch);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _openInAppMap,
      borderRadius: BorderRadius.circular(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 220,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFE5EFEA),
            border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 1.5),
          ),
          child: Stack(
            children: [
              // Real Map Embedded
              Positioned.fill(
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: LatLng(latitude, longitude),
                    initialZoom: 15.0,
                    interactionOptions: const InteractionOptions(flags: InteractiveFlag.none), // Static map for preview
                  ),
                  children: [
                    // TileLayer(
                    //   urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.webp',
                    //   userAgentPackageName: 'com.example.alkarmoshi',
                    // ),
                    TileLayer(
  urlTemplate: 'https://{s}.basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}{r}.png',
  subdomains: const ['a', 'b', 'c', 'd'],
  userAgentPackageName: 'algedawy89.alkarmoshi.foods',
),
SizedBox(height: 10,),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: LatLng(latitude, longitude),
                          width: 160,
                          height: 50,
                          alignment: Alignment.topCenter,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
                                ),
                                child: Text(
                                  branchName.replaceAll("مطاعم القرموشي ", ""),
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),


                              const Icon(
                                Icons.location_on,
                                size: 34,
                                color: AppColors.primary,
                              ),


                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
SizedBox(height: 10,),

              // Top Badge Header
              Positioned(
                top: 10,
                right: 10,
                left: 10,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.92),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        color: AppColors.primary,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          address,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                          softWrap: true,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Map Action Buttons (In-App Map & External Map)
              Positioned(
                bottom: 10,
                left: 10,
                right: 10,
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _openInAppMap,
                        icon: const Icon(Icons.map, size: 15,color:AppColors.secondaryDark ),
                        label: const Text(
                          "عرض موقع الفرع",
                          style: TextStyle(
                              fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: _openExternalMap,
                      icon: const Icon(Icons.directions_outlined, size: 15),
                      label: const Text(
                        "التنقل عبر Google Maps",
                        style: TextStyle(
                            fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        backgroundColor: Colors.white.withOpacity(0.9),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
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
}


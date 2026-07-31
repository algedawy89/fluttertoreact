import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';
import '../theme/app_colors.dart';
import '../../app/data/models/branch_model.dart';

class RealMapEngine extends StatefulWidget {
  final double initialLat;
  final double initialLng;
  final double initialZoom;
  final List<BranchModel>? branches;
  final BranchModel? selectedBranch;
  final ValueChanged<BranchModel>? onBranchSelected;
  final ValueChanged<LatLng>? onPositionChanged;
  final bool isPickerMode;

  const RealMapEngine({
    super.key,
    this.initialLat = 15.369444, // Sanaa center
    this.initialLng = 44.191000,
    this.initialZoom = 13.0,
    this.branches,
    this.selectedBranch,
    this.onBranchSelected,
    this.onPositionChanged,
    this.isPickerMode = false,
  });

  @override
  State<RealMapEngine> createState() => _RealMapEngineState();
}

class _RealMapEngineState extends State<RealMapEngine> {
  late final MapController _mapController;
  late LatLng _currentCenter;
  late double _currentZoom;

  LatLng? _userGpsLocation;
  bool _isLocating = false;

  List<LatLng> _restaurants = [];
  List<LatLng> _supermarkets = [];
  List<LatLng> _hotels = [];
  bool _isLoadingPois = false;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _currentCenter = LatLng(widget.initialLat, widget.initialLng);
    _currentZoom = widget.initialZoom;
    _loadPOIs(_currentCenter.latitude, _currentCenter.longitude);
  }

  @override
  void didUpdateWidget(covariant RealMapEngine oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedBranch != null &&
        widget.selectedBranch != oldWidget.selectedBranch) {
      final newCenter = LatLng(
          widget.selectedBranch!.latitude, widget.selectedBranch!.longitude);
      _mapController.move(newCenter, _currentZoom);
      _loadPOIs(newCenter.latitude, newCenter.longitude);
    }
  }

  Future<List<LatLng>> _fetchNearbyPlaces(
      double lat, double lng, String type) async {
    final query = '''
      [out:json];
      node["$type"](around:2000, $lat, $lng);
      out;
    ''';

    try {
      final response = await http.get(Uri.parse(
          'https://overpass-api.de/api/interpreter?data=${Uri.encodeComponent(query)}'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List<LatLng> places = [];
        for (var element in data['elements']) {
          places.add(LatLng(element['lat'], element['lon']));
        }
        return places;
      }
    } catch (e) {
      debugPrint("Error fetching POIs: $e");
    }
    return [];
  }

  Future<void> _loadPOIs(double lat, double lng) async {
    if (_isLoadingPois) return;
    setState(() => _isLoadingPois = true);

    final results = await Future.wait([
      _fetchNearbyPlaces(lat, lng, 'amenity=restaurant'),
      _fetchNearbyPlaces(lat, lng, 'shop=supermarket'),
      _fetchNearbyPlaces(lat, lng, 'tourism=hotel'),
    ]);

    if (mounted) {
      setState(() {
        _restaurants = results[0];
        _supermarkets = results[1];
        _hotels = results[2];
        _isLoadingPois = false;
      });
    }
  }

  Future<void> _requestGPSLocation() async {
    setState(() {
      _isLocating = true;
    });

    final status = await Permission.location.request();

    if (status.isGranted || status.isLimited) {
      try {
        bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (!serviceEnabled) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("يرجى تفعيل خدمة الموقع (GPS) في هاتفك."),
              backgroundColor: Colors.amber,
            ),
          );
          setState(() {
            _isLocating = false;
          });
          return;
        }

        Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high);

        final realGps = LatLng(position.latitude, position.longitude);

        setState(() {
          _userGpsLocation = realGps;
          _isLocating = false;
        });

        _mapController.move(realGps, 15.0);

        if (widget.isPickerMode && widget.onPositionChanged != null) {
          widget.onPositionChanged!(realGps);
        }

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("تم تحديد موقعك الحالي بنجاح "),
            backgroundColor: AppColors.openGreen,
            duration: Duration(seconds: 2),
          ),
        );
      } catch (e) {
        setState(() {
          _isLocating = false;
        });
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("حدث خطأ أثناء محاولة جلب موقعك."),
            backgroundColor: Colors.red,
          ),
        );
      }
    } else {
      setState(() {
        _isLocating = false;
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("يرجى منح إذن الوصول إلى موقع GPS."),
          backgroundColor: Colors.amber,
        ),
      );
    }
  }

  void _zoomIn() {
    final z = _mapController.camera.zoom + 1;
    _mapController.move(_mapController.camera.center, z);
  }

  void _zoomOut() {
    final z = _mapController.camera.zoom - 1;
    _mapController.move(_mapController.camera.center, z);
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _currentCenter,
              initialZoom: _currentZoom,
              onPositionChanged: (position, hasGesture) {
                if (widget.isPickerMode && hasGesture) {
                  if (widget.onPositionChanged != null) {
                    widget.onPositionChanged!(position.center);
                  }
                }
              },
            ),
            children: [
              // TileLayer(
              //   urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              //   userAgentPackageName: 'com.example.alkarmoshi',
              // ),
              TileLayer(
                urlTemplate:
                    'https://{s}.basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}{r}.png',
                subdomains: const ['a', 'b', 'c', 'd'],
                userAgentPackageName: 'algedawy89.alkarmoshi.foods',
              ),
              if (_restaurants.isNotEmpty)
                MarkerLayer(
                  markers: _restaurants
                      .map((p) => Marker(
                            point: p,
                            width: 24,
                            height: 24,
                            child: const Icon(Icons.restaurant,
                                color: Colors.orange, size: 16),
                          ))
                      .toList(),
                ),
              if (_supermarkets.isNotEmpty)
                MarkerLayer(
                  markers: _supermarkets
                      .map((p) => Marker(
                            point: p,
                            width: 24,
                            height: 24,
                            child: const Icon(Icons.local_grocery_store,
                                color: Colors.blue, size: 16),
                          ))
                      .toList(),
                ),
              if (_hotels.isNotEmpty)
                MarkerLayer(
                  markers: _hotels
                      .map((p) => Marker(
                            point: p,
                            width: 24,
                            height: 24,
                            child: const Icon(Icons.hotel,
                                color: Colors.purple, size: 16),
                          ))
                      .toList(),
                ),
              if (widget.branches != null && !widget.isPickerMode)
                MarkerLayer(
                  markers: widget.branches!.map((b) {
                    final isSelected = widget.selectedBranch?.id == b.id;
                    return Marker(
                      point: LatLng(b.latitude, b.longitude),
                      width: 160,
                      height: 90,
                      alignment: Alignment.topCenter,
                      child: GestureDetector(
                        onTap: () {
                          if (widget.onBranchSelected != null) {
                            widget.onBranchSelected!(b);
                          }
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primary
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                      color: Colors.black26, blurRadius: 4)
                                ],
                              ),
                              child: Text(
                                b.name.replaceAll("مطاعم القرموشي ", ""),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected
                                      ? Colors.white
                                      : AppColors.textPrimary,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.location_on,
                              size: isSelected ? 34 : 26,
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.primaryDark,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              if (_userGpsLocation != null && !widget.isPickerMode)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _userGpsLocation!,
                      width: 40,
                      height: 40,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.blue.shade600,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            boxShadow: const [
                              BoxShadow(color: Colors.black26, blurRadius: 4)
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
            ],
          ),

          // Location Picker Center Pin (When in Location Picker mode)
          if (widget.isPickerMode)
            const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.location_pin, color: Colors.red, size: 42),
                  SizedBox(height: 42), // offset to point tip exactly at center
                ],
              ),
            ),

          // Map Controls (Zoom In/Out + GPS Location Trigger Button)
          Positioned(
            right: 12,
            bottom: 12,
            child: Column(
              children: [
                FloatingActionButton.small(
                  heroTag: "gps_btn_${DateTime.now().millisecondsSinceEpoch}",
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primary,
                  onPressed: _isLocating ? null : _requestGPSLocation,
                  child: _isLocating
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.my_location, size: 18),
                ),
                const SizedBox(height: 6),
                FloatingActionButton.small(
                  heroTag: "zoom_in_${DateTime.now().millisecondsSinceEpoch}",
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primary,
                  onPressed: _zoomIn,
                  child: const Icon(Icons.add, size: 18),
                ),
                const SizedBox(height: 6),
                FloatingActionButton.small(
                  heroTag: "zoom_out_${DateTime.now().millisecondsSinceEpoch}",
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primary,
                  onPressed: _zoomOut,
                  child: const Icon(Icons.remove, size: 18),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

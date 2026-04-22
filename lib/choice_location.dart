import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'map_picker_screen.dart';
import 'favorites_screen.dart';
import 'settings_screen.dart';
import 'ratings_screen.dart';
import 'trip_requests_screen.dart';

class ChoiceLocation extends StatefulWidget {
  const ChoiceLocation({super.key});

  @override
  State<ChoiceLocation> createState() => _ChoiceLocationState();
}

class _ChoiceLocationState extends State<ChoiceLocation> {
  // سعر الفلاج (أول 2 كم) + سعر كل كم إضافي (جنيه)
  static const Map<String, Map<String, double>> _vehiclePricing = {
    'سيارة':     {'flag': 15, 'perKm': 6},
    'مينيفان':   {'flag': 20, 'perKm': 8},
    'سيدان':     {'flag': 15, 'perKm': 6},
    'رياضي':     {'flag': 25, 'perKm': 10},
    'موتوسيكل':  {'flag': 8,  'perKm': 3},
    'شاحنة':     {'flag': 40, 'perKm': 15},
    'فان':       {'flag': 25, 'perKm': 9},
    'توصيل':     {'flag': 12, 'perKm': 5},
    'باص':       {'flag': 35, 'perKm': 12},
  };

  final List<Map<String, String>> vehicleTypes = [
    {'image': 'assets/images/rase.jpg'},
    {'image': 'assets/images/mini-van.jpg'},
    {'image': 'assets/images/mecrobus.jpg'},
    {'image': 'assets/images/car.jpg'},
    {'image': 'assets/images/mini-bus.jpg'},
    {'image': 'assets/images/red-car.jpg'},
    {
      'image': 'assets/images/bc2c08af2c9d83a18004c8f663aa2e4091c172f4.jpg',
    },
    {'image': 'assets/images/white-car.jpg'},
    {'image': 'assets/images/bus.jpg'},
  ];

  final Set<String> _favorites = {};

  final List<Map<String, String>> recentTrips = [
    {'title': 'رمسيس إلى ميدان الساعة'},
    {'title': 'عبود إلى جامعة عين شمس'},
    {'title': 'الهرم إلى الزمالك'},
  ];

  void _saveTrip() {
    if (!_routeReady) return;
    // عنوان الرحلة: أول جزء من A إلى أول جزء من B
    final from = _addressA.split('،').first.trim();
    final to = _addressB.split('،').first.trim();
    final tripTitle = '$from إلى $to';

    setState(() {
      // شيل لو موجودة قبل كده عشان متتكررش
      recentTrips.removeWhere((t) => t['title'] == tripTitle);
      // ضيفها في الأول
      recentTrips.insert(0, {'title': tripTitle});
      // خلي القائمة بحد أقصى 10 رحلات
      if (recentTrips.length > 10) recentTrips.removeLast();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'تم حفظ الرحلة ✅',
          textDirection: TextDirection.rtl,
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF1FA779),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }
  int? selectedVehicleIndex;

  String _addressA = 'اختر موقعك الحالي';
  String _addressB = 'اختر عنوان الوجهة';
  LatLng? _locationA;
  LatLng? _locationB;

  // Route info
  String _distanceText = '--';
  String _durationText = '--';
  double _distanceKm = 0;
  bool _isCalculating = false;

  String get _priceText {
    if (_distanceKm == 0 || selectedVehicleIndex == null) return '--';
    final label = vehicleTypes[selectedVehicleIndex!]['label'] ?? 'سيارة';
    final pricing = _vehiclePricing[label] ?? {'flag': 15.0, 'perKm': 6.0};
    final flag = pricing['flag']!;
    final perKm = pricing['perKm']!;
    double price;
    if (_distanceKm <= 2) {
      price = flag;
    } else {
      price = flag + (_distanceKm - 2) * perKm;
    }
    return '${price.toStringAsFixed(0)} جنيه';
  }

  Future<void> _openMapPicker({required bool isA}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MapPickerScreen(title: isA ? 'من A' : 'الى B'),
      ),
    );
    if (result != null) {
      setState(() {
        if (isA) {
          _addressA = result['address'];
          _locationA = result['location'];
        } else {
          _addressB = result['address'];
          _locationB = result['location'];
        }
      });
      // حساب المسافة لو الاتنين اتحددوا
      if (_locationA != null && _locationB != null) {
        await _calculateRoute();
      }
    }
  }

  Future<void> _calculateRoute() async {
    if (_locationA == null || _locationB == null) return;
    setState(() => _isCalculating = true);

    try {
      final url = Uri.parse(
        'https://router.project-osrm.org/route/v1/driving/'
        '${_locationA!.longitude},${_locationA!.latitude};'
        '${_locationB!.longitude},${_locationB!.latitude}'
        '?overview=false',
      );
      final res = await http.get(url, headers: {'User-Agent': 'FlutterApp'});

      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        if (data['code'] == 'Ok') {
          final route = data['routes'][0];
          final double distanceMeters = route['distance'].toDouble();
          final double durationSeconds = route['duration'].toDouble();

          // تحويل المسافة
          final double km = distanceMeters / 1000;
          String distStr;
          if (distanceMeters >= 1000) {
            distStr = '${km.toStringAsFixed(1)} كم';
          } else {
            distStr = '${distanceMeters.toInt()} متر';
          }

          setState(() => _distanceKm = km);
          // تحويل الوقت
          String durStr;
          final int totalMinutes = (durationSeconds / 60).round();
          if (totalMinutes >= 60) {
            final int hours = totalMinutes ~/ 60;
            final int mins = totalMinutes % 60;
            durStr = mins > 0 ? '$hours س $mins د' : '$hours ساعة';
          } else {
            durStr = '$totalMinutes دقيقة';
          }

          setState(() {
            _distanceText = distStr;
            _durationText = durStr;
          });
        }
      }
    } catch (_) {
      setState(() {
        _distanceText = 'خطأ';
        _durationText = 'خطأ';
      });
    }

    setState(() => _isCalculating = false);
  }

  bool get _routeReady => _locationA != null && _locationB != null;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 251, 201, 3),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                            color: Color.fromRGBO(0, 0, 0, 0.12),
                            blurRadius: 12,
                            offset: Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.notifications, color: Colors.white),
                    ),
                    Row(
                      children: [
                        Container(
                          width: 110,
                          height: 110,
                          child: Image.asset(
                              'assets/images/joly.png',
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.local_taxi,
                                size: 40,
                                color: Color(0xFF264653),
                              ),
                            ),
                        ),
                        const SizedBox(width: 10),
                        Column(crossAxisAlignment: CrossAxisAlignment.end),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 22),

                // Vehicle types
                Wrap(
                  spacing: 5,
                  runSpacing: 10,
                  children: vehicleTypes.asMap().entries.map((entry) {
                    return _buildVehicleType(
                      image: entry.value['image'] ?? 'assets/images/joly.png',
                      label: entry.value['label'] ?? 'سيارة',
                      index: entry.key,
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),

                const Text(
                  'اختر وجهتك',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF264653),
                  ),
                ),
                const SizedBox(height: 16),

                _buildLocationCard(
                  label: 'من A',
                  hint: _addressA,
                  icon: Icons.location_on,
                  onTap: () => _openMapPicker(isA: true),
                ),
                const SizedBox(height: 12),
                _buildLocationCard(
                  label: 'الى B',
                  hint: _addressB,
                  icon: Icons.flag,
                  onTap: () => _openMapPicker(isA: false),
                ),
                const SizedBox(height: 22),

                // Route info card
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.06),
                        blurRadius: 24,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 220,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFFE8F3F6), Color(0xFFF7FAFC)],
                              ),
                            ),
                          ),
                          // Duration badge (top right)
                          Positioned(
                            right: 16,
                            top: 16,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E8BC3),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: _isCalculating
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          _durationText,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          _routeReady ? 'وقت الرحلة' : 'اختر الموقعين',
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                          // Distance badge (bottom left)
                          Positioned(
                            left: 16,
                            bottom: 16,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1FA779),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: _isCalculating
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          _distanceText,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          _routeReady ? 'المسافة' : '--',
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                          // Markers
                          Positioned(
                            left: 24,
                            top: 24,
                            child: _buildRouteMarker(
                                color: const Color(0xFF1FA779), label: 'B'),
                          ),
                          Positioned(
                            right: 24,
                            bottom: 24,
                            child: _buildRouteMarker(
                                color: const Color(0xFF1E8BC3), label: 'A'),
                          ),
                          Positioned(
                            left: 28,
                            right: 28,
                            top: 80,
                            child: Container(
                              height: 2,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(1),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _routeReady
                                ? _addressB.split('،').first
                                : 'الوجهة',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF264653),
                            ),
                          ),
                          Text(
                            _routeReady
                                ? _addressA.split('،').first
                                : 'موقعك',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF264653),
                            ),
                          ),
                        ],
                      ),
                      // ── سعر الرحلة ──
                      if (_routeReady) ...[
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF8E1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: const Color(0xFFF2B90F), width: 1.4),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.monetization_on,
                                      color: Color(0xFFF2B90F), size: 22),
                                  const SizedBox(width: 8),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'سعر الرحلة',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF9A9A9A),
                                        ),
                                      ),
                                      Text(
                                        selectedVehicleIndex == null
                                            ? 'اختر نوع العربية أولاً'
                                            : vehicleTypes[selectedVehicleIndex!]['label']!,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF264653),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 18, vertical: 10),
                                decoration: BoxDecoration(
                                  color: selectedVehicleIndex != null
                                      ? const Color(0xFFF2B90F)
                                      : const Color(0xFFE0E0E0),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  _isCalculating ? '...' : _priceText,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: selectedVehicleIndex != null
                                        ? Colors.black
                                        : Colors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                SizedBox(
                  height: 54,
                  child: ElevatedButton(
                    onPressed: _routeReady ? () {
                      _saveTrip();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TripRequestsScreen(
                            addressA: _addressA,
                            addressB: _addressB,
                            distanceText: _distanceText,
                            durationText: _durationText,
                            priceText: _priceText,
                          ),
                        ),
                      );
                    } : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF2B90F),
                      disabledBackgroundColor: const Color(0xFFE0E0E0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'الاستمرار',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                const Text(
                  'قائمة الرحلات الأخيرة',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF264653),
                  ),
                ),
                const SizedBox(height: 12),
                Column(
                  children: recentTrips
                      .map((trip) => _buildRecentTripItem(trip['title']!))
                      .toList(),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Color(0x11000000),
                blurRadius: 20,
                offset: Offset(0, -5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNavItem(Icons.home, 'الرئيسية', active: true),
              _buildNavItem(Icons.favorite, 'المفضلة', onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FavoritesScreen(
                      favorites: _favorites,
                      onRemove: (title) {
                        setState(() => _favorites.remove(title));
                      },
                    ),
                  ),
                );
              }),
              _buildNavItem(Icons.star_border, 'التقييم', onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RatingsScreen(),
                  ),
                );
              }),
              _buildNavItem(Icons.settings, 'الإعدادات', onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SettingsScreen(),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVehicleType({
    required String image,
    required String label,
    required int index,
  }) {
    final isSelected = selectedVehicleIndex == index;
    return GestureDetector(
      onTap: () => setState(
          () => selectedVehicleIndex = isSelected ? null : index),      child: Container(
        width: 90,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? const Color(0xFFF2B90F) : Colors.transparent,
            width: 3,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              image,
              width: 80,
              height: 80,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.directions_car,
                color: Color(0xFF264653),
                size: 50,
              ),
            ),
            const SizedBox(height: 6),
            // label مخفي
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationCard({
    required String label,
    required String hint,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFD9E5E8), width: 1.2),
        ),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF7F9FC),
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.all(12),
              child: Icon(icon, color: const Color(0xFFE79A1E)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF264653),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    hint,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF9A9A9A),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                size: 16, color: Color(0xFF9A9A9A)),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteMarker({required Color color, required String label}) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }

  Widget _buildRecentTripItem(String title) {
    final isFav = _favorites.contains(title);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.04),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                if (isFav) {
                  _favorites.remove(title);
                } else {
                  _favorites.add(title);
                }
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isFav ? 'تمت الإزالة من المفضلة' : 'تمت الإضافة إلى المفضلة ❤️',
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  backgroundColor:
                      isFav ? Colors.grey[700] : const Color(0xFFF2B90F),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isFav
                    ? const Color(0xFFFFE0E0)
                    : const Color(0xFFFFE7B1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.red : const Color(0xFFF2B90F),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF264653),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFF45B4FF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            ),
            child: const Text(
              'اختر',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label,
      {bool active = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: active ? const Color(0xFFFFE48A) : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              color:
                  active ? const Color(0xFF264653) : const Color(0xFF9A9A9A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color:
                  active ? const Color(0xFF264653) : const Color(0xFF9A9A9A),
            ),
          ),
        ],
      ),
    );
  }
}

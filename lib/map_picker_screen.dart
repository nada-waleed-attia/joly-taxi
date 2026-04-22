import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MapPickerScreen extends StatefulWidget {
  final String title;
  const MapPickerScreen({super.key, required this.title});

  @override
  State<MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends State<MapPickerScreen> {
  final MapController _mapController = MapController();
  LatLng _selectedLocation = const LatLng(30.0444, 31.2357);
  String _selectedAddress = 'جاري تحديد العنوان...';
  bool _isLoading = false;
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  bool _showResults = false;

  // حدود مصر الجغرافية
  static const LatLng _egyptSW = LatLng(21.9, 24.6);
  static const LatLng _egyptNE = LatLng(31.8, 36.9);

  bool _isInsideEgypt(LatLng point) {
    return point.latitude >= _egyptSW.latitude &&
        point.latitude <= _egyptNE.latitude &&
        point.longitude >= _egyptSW.longitude &&
        point.longitude <= _egyptNE.longitude;
  }

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        final pos = await Geolocator.getCurrentPosition();
        if (!mounted) return;
        setState(() {
          _selectedLocation = LatLng(pos.latitude, pos.longitude);
        });
        _mapController.move(_selectedLocation, 15);
        await _reverseGeocode(_selectedLocation);
      }
    } catch (_) {}
    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  Future<void> _reverseGeocode(LatLng point) async {
    try {
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse?lat=${point.latitude}&lon=${point.longitude}&format=json&accept-language=ar',
      );
      final res = await http.get(url, headers: {'User-Agent': 'FlutterApp'});
      if (!mounted) return;
      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        setState(() {
          _selectedAddress = data['display_name'] ?? 'عنوان غير معروف';
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _selectedAddress = 'تعذر تحديد العنوان');
    }
  }

  Future<void> _searchAddress(String query) async {
    if (query.isEmpty) {
      if (!mounted) return;
      setState(() => _showResults = false);
      return;
    }
    try {
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=5&accept-language=ar&countrycodes=eg',
      );
      final res = await http.get(url, headers: {'User-Agent': 'FlutterApp'});
      if (!mounted) return;
      if (res.statusCode == 200) {
        final List data = json.decode(res.body);
        setState(() {
          _searchResults = data
              .map((e) => {
                    'name': e['display_name'],
                    'lat': double.parse(e['lat']),
                    'lon': double.parse(e['lon']),
                  })
              .toList();
          _showResults = _searchResults.isNotEmpty;
        });
      }
    } catch (_) {}
  }

  void _selectSearchResult(Map<String, dynamic> result) {
    final loc = LatLng(result['lat'], result['lon']);
    if (!_isInsideEgypt(loc)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'يرجى اختيار موقع داخل مصر فقط 🇪🇬',
            textDirection: TextDirection.rtl,
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          backgroundColor: const Color(0xFFE74C3C),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }
    setState(() {
      _selectedLocation = loc;
      _selectedAddress = result['name'];
      _showResults = false;
      _searchController.text = result['name'];
    });
    _mapController.move(loc, 15);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: const LatLng(26.8206, 30.8025), // مركز مصر
                initialZoom: 6.0,
                minZoom: 6.0,
                maxZoom: 18.0,
                cameraConstraint: CameraConstraint.containCenter(
                  bounds: LatLngBounds(_egyptSW, _egyptNE),
                ),
                onTap: (_, point) async {
                  if (!_isInsideEgypt(point)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text(
                          'يرجى اختيار موقع داخل مصر فقط 🇪🇬',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        backgroundColor: const Color(0xFFE74C3C),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                    return;
                  }
                  setState(() {
                    _selectedLocation = point;
                    _selectedAddress = 'جاري تحديد العنوان...';
                  });
                  await _reverseGeocode(point);
                },
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.my',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _selectedLocation,
                      width: 50,
                      height: 50,
                      child: const Icon(
                        Icons.location_pin,
                        color: Color(0xFFE79A1E),
                        size: 50,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Top bar
            SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: const [
                                BoxShadow(
                                    color: Color(0x22000000), blurRadius: 8)
                              ],
                            ),
                            child: const Icon(Icons.arrow_back_ios_new,
                                size: 18),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: const [
                                BoxShadow(
                                    color: Color(0x22000000), blurRadius: 8)
                              ],
                            ),
                            child: TextField(
                              controller: _searchController,
                              textDirection: TextDirection.rtl,
                              decoration: const InputDecoration(
                                hintText: 'ابحث عن عنوان في مصر...',
                                hintTextDirection: TextDirection.rtl,
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 12),
                                prefixIcon: Icon(Icons.search,
                                    color: Color(0xFFE79A1E)),
                              ),
                              onChanged: _searchAddress,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_showResults)
                    Container(
                      margin:
                          const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: const [
                          BoxShadow(
                              color: Color(0x22000000), blurRadius: 8)
                        ],
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: _searchResults.length,
                        separatorBuilder: (_, __) =>
                            const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final r = _searchResults[i];
                          return ListTile(
                            leading: const Icon(Icons.location_on,
                                color: Color(0xFFE79A1E)),
                            title: Text(
                              r['name'],
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 13),
                            ),
                            onTap: () => _selectSearchResult(r),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),

            // Bottom confirm
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(color: Color(0x22000000), blurRadius: 16)
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                          fontSize: 13, color: Color(0xFF9A9A9A)),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: Color(0xFFE79A1E), size: 18),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            _selectedAddress,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF264653),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _isLoading
                            ? null
                            : () => Navigator.pop(context, {
                                  'address': _selectedAddress,
                                  'location': _selectedLocation,
                                }),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF2B90F),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'تأكيد الموقع',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            if (_isLoading)
              const Center(child: CircularProgressIndicator()),

            // My location button
            Positioned(
              left: 16,
              bottom: 180,
              child: FloatingActionButton.small(
                onPressed: _getCurrentLocation,
                backgroundColor: Colors.white,
                child: const Icon(Icons.my_location,
                    color: Color(0xFF264653)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

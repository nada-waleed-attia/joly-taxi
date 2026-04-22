import 'package:flutter/material.dart';

class DriverTripDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> trip;
  const DriverTripDetailsScreen({super.key, required this.trip});

  @override
  State<DriverTripDetailsScreen> createState() =>
      _DriverTripDetailsScreenState();
}

class _DriverTripDetailsScreenState extends State<DriverTripDetailsScreen> {
  int _currentStep = 0;

  final List<Map<String, String>> _steps = [
    {'label': 'وقت الوصول للعميل', 'time': '3 دقائق المسافة 2 كم'},
    {'label': 'وقت الوصول للشغل', 'time': '3 دقائق المسافة 2 كم'},
    {'label': 'تم الوصول لموقع العميل', 'time': ''},
  ];

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F9FC),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── AppBar ──
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [
                            BoxShadow(
                                color: Color(0x11000000), blurRadius: 8)
                          ],
                        ),
                        child: const Icon(Icons.arrow_back_ios_new,
                            size: 18, color: Color(0xFF264653)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'معلومات الرحلة',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF264653),
                      ),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1FA779),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                      ),
                      child: const Text('اتصال',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // ── بيانات العميل ──
                _buildCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('بيانات العميل',
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF264653))),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEFEFEF),
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: const Color(0xFFF2B90F), width: 2),
                            ),
                            child: const Icon(Icons.person,
                                size: 26, color: Color(0xFF264653)),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(trip['clientName'],
                                  style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF264653))),
                              Row(
                                children: [
                                  const Icon(Icons.star,
                                      color: Color(0xFFF2B90F), size: 13),
                                  const SizedBox(width: 3),
                                  Text('${trip['rating']}',
                                      style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF264653))),
                                  Text('  •  ${trip['trips']} رحلة',
                                      style: const TextStyle(
                                          fontSize: 11,
                                          color: Color(0xFF9A9A9A))),
                                ],
                              ),
                              Text(trip['carType'],
                                  style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF9A9A9A))),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // ── الوجهة والمسافة ──
                _buildCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('الوجهة والمسافة',
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF264653))),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Icon(Icons.access_time,
                              size: 13, color: Color(0xFF9A9A9A)),
                          const SizedBox(width: 4),
                          Text(
                              'الى A المسافة ${trip['distanceA']} ${trip['timeA']}',
                              style: const TextStyle(
                                  fontSize: 12, color: Color(0xFF9A9A9A))),
                        ],
                      ),
                      const SizedBox(height: 6),
                      _buildLocationChip(Icons.location_on, trip['fromA'],
                          const Color(0xFF1E8BC3)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.access_time,
                              size: 13, color: Color(0xFF9A9A9A)),
                          const SizedBox(width: 4),
                          Text(
                              'الى B المسافة ${trip['distanceB']} ${trip['timeB']}',
                              style: const TextStyle(
                                  fontSize: 12, color: Color(0xFF9A9A9A))),
                        ],
                      ),
                      const SizedBox(height: 6),
                      _buildLocationChip(
                          Icons.flag, trip['toB'], const Color(0xFF1FA779)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // ── خريطة placeholder ──
                Container(
                  height: 140,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F3F6),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.map_outlined,
                                size: 40, color: Color(0xFF1E8BC3)),
                            SizedBox(height: 6),
                            Text('خريطة الرحلة',
                                style: TextStyle(
                                    color: Color(0xFF1E8BC3),
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E8BC3),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text('1 دقيقة',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1FA779),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text('${trip['distanceB']}',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // ── ملاحظات ──
                _buildCard(
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline,
                          size: 16, color: Color(0xFF9A9A9A)),
                      const SizedBox(width: 8),
                      const Text('ملاحظات  ',
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF264653))),
                      Expanded(
                        child: Text(trip['notes'],
                            style: const TextStyle(
                                fontSize: 12, color: Color(0xFF9A9A9A))),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // ── تايم لاين ──
                _buildCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(_steps.length, (i) {
                      final done = i <= _currentStep;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Column(
                              children: [
                                GestureDetector(
                                  onTap: () => setState(
                                      () => _currentStep = i),
                                  child: Container(
                                    width: 14,
                                    height: 14,
                                    decoration: BoxDecoration(
                                      color: done
                                          ? const Color(0xFF1FA779)
                                          : const Color(0xFFD9E5E8),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                if (i < _steps.length - 1)
                                  Container(
                                      width: 2,
                                      height: 24,
                                      color: const Color(0xFFD9E5E8)),
                              ],
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _steps[i]['label']!,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: done
                                      ? const Color(0xFF264653)
                                      : const Color(0xFF9A9A9A),
                                  fontWeight: done
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                            if (_steps[i]['time']!.isNotEmpty)
                              Text(_steps[i]['time']!,
                                  style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF1FA779),
                                      fontWeight: FontWeight.w600)),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 16),

                // ── زراري إلغاء + بداية الرحلة ──
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFE74C3C)),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          padding:
                              const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('إلغاء الرحلة',
                            style: TextStyle(
                                color: Color(0xFFE74C3C),
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            if (_currentStep < _steps.length - 1) {
                              _currentStep++;
                            }
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF2B90F),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          elevation: 0,
                          padding:
                              const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('بداية الرحلة',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 15)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.04),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildLocationChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(label,
              style: TextStyle(
                  fontSize: 13,
                  color: color,
                  fontWeight: FontWeight.w600)),
          const SizedBox(width: 8),
          Icon(Icons.close, size: 14, color: color.withOpacity(0.5)),
        ],
      ),
    );
  }
}

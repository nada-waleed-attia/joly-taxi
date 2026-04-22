import 'package:flutter/material.dart';

class TripRequestsScreen extends StatefulWidget {
  final String addressA;
  final String addressB;
  final String distanceText;
  final String durationText;
  final String priceText;

  const TripRequestsScreen({
    super.key,
    required this.addressA,
    required this.addressB,
    required this.distanceText,
    required this.durationText,
    required this.priceText,
  });

  @override
  State<TripRequestsScreen> createState() => _TripRequestsScreenState();
}

class _TripRequestsScreenState extends State<TripRequestsScreen> {
  bool _autoAccept = true;
  String? _acceptedDriverId;

  final List<Map<String, dynamic>> _drivers = [
    {
      'id': '1',
      'name': 'علي حسين',
      'rating': 4.8,
      'trips': 114,
      'car': 'تويوتا كورولا 2025',
      'plate': 'أ ب ج - 1234',
      'eta': '5 دقائق',
      'distance': '2 كم',
      'image': null,
    },
    {
      'id': '2',
      'name': 'اشرف علي',
      'rating': 4.0,
      'trips': 200,
      'car': 'هيونداي اكتيف 2022',
      'plate': 'م ب ج - 1434',
      'eta': '7 دقائق',
      'distance': '5 كم',
      'image': null,
    },
    {
      'id': '3',
      'name': 'كريم محمود',
      'rating': 4.6,
      'trips': 87,
      'car': 'كيا سيراتو 2023',
      'plate': 'س ع د - 5678',
      'eta': '10 دقائق',
      'distance': '7 كم',
      'image': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F9FC),
        body: SafeArea(
          child: Column(
            children: [
              // ── Header ──
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF3C4),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.arrow_forward_ios,
                                size: 18, color: Color(0xFF264653)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'طلبات قبول الرحلة',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF264653),
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () => setState(() {}),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E8BC3),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                          ),
                          child: const Text('تحديث',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Auto accept toggle
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F9FC),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Switch(
                            value: _autoAccept,
                            onChanged: (v) =>
                                setState(() => _autoAccept = v),
                            activeColor: const Color(0xFF1FA779),
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'قبول تلقائي لاول كابتن بالسعر العادل',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF264653),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ── Trip info bar ──
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(0, 0, 0, 0.05),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: Color(0xFF1E8BC3), size: 16),
                        const SizedBox(width: 6),
                        const Text('من A  ',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xFF9A9A9A))),
                        Expanded(
                          child: Text(
                            widget.addressA.split('،').first,
                            style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF264653)),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.flag,
                            color: Color(0xFF1FA779), size: 16),
                        const SizedBox(width: 6),
                        const Text('الى B  ',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xFF9A9A9A))),
                        Expanded(
                          child: Text(
                            widget.addressB.split('،').first,
                            style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF264653)),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildInfoChip(Icons.straighten,
                            widget.distanceText, const Color(0xFF1E8BC3)),
                        _buildInfoChip(Icons.access_time,
                            widget.durationText, const Color(0xFF1FA779)),
                        _buildInfoChip(Icons.monetization_on,
                            widget.priceText, const Color(0xFFF2B90F)),
                      ],
                    ),
                  ],
                ),
              ),

              // ── Drivers list ──
              Expanded(
                child: _acceptedDriverId != null
                    ? _buildAccepted()
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _drivers.length,
                        itemBuilder: (context, index) =>
                            _buildDriverCard(_drivers[index]),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(text,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color)),
      ],
    );
  }

  Widget _buildDriverCard(Map<String, dynamic> driver) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.05),
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // صورة الكابتن
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFEFEF),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: const Color(0xFFF2B90F), width: 2),
                ),
                child: const Icon(Icons.person,
                    size: 32, color: Color(0xFF264653)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      driver['name'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF264653),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            color: Color(0xFFF2B90F), size: 14),
                        const SizedBox(width: 3),
                        Text(
                          '${driver['rating']}',
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF264653)),
                        ),
                        const Text('  •  ',
                            style: TextStyle(color: Color(0xFF9A9A9A))),
                        Text(
                          '${driver['trips']} رحلة',
                          style: const TextStyle(
                              fontSize: 12, color: Color(0xFF9A9A9A)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${driver['car']}  •  ${driver['plate']}',
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF9A9A9A)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // وقت الوصول
              Row(
                children: [
                  const Icon(Icons.access_time,
                      size: 14, color: Color(0xFF9A9A9A)),
                  const SizedBox(width: 4),
                  Text(
                    'وقت الوصول ${driver['eta']} المسافة ${driver['distance']}',
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF9A9A9A)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              // السعر
              Text(
                'السعر : ${widget.priceText}',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE74C3C),
                ),
              ),
              const Spacer(),
              // زرار رفض
              ElevatedButton(
                onPressed: () {
                  setState(() => _drivers
                      .removeWhere((d) => d['id'] == driver['id']));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE74C3C),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                ),
                child: const Text('رفض',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 8),
              // زرار قبول
              ElevatedButton(
                onPressed: () {
                  setState(
                      () => _acceptedDriverId = driver['id']);
                  _showAcceptedDialog(driver);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1FA779),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                ),
                child: const Text('قبول',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAccepted() {
    final driver = _drivers.firstWhere(
        (d) => d['id'] == _acceptedDriverId,
        orElse: () => _drivers.first);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: Color(0xFFE3F6EC),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle,
                  color: Color(0xFF1FA779), size: 44),
            ),
            const SizedBox(height: 16),
            const Text(
              'تم قبول الرحلة',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF264653),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'الكابتن ${driver['name']} في طريقه إليك',
              style: const TextStyle(
                  fontSize: 14, color: Color(0xFF9A9A9A)),
            ),
            const SizedBox(height: 24),
            _buildTimelineStep('وقت الوصول', driver['eta'], true),
            _buildTimelineStep('وقت وصول الكابتن', driver['eta'], true),
            _buildTimelineStep('تم الوصول للموقع', '', false),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF2B90F),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18)),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'بداية الرحلة',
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
    );
  }

  Widget _buildTimelineStep(String label, String value, bool done) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: done
                      ? const Color(0xFF1FA779)
                      : const Color(0xFFD9E5E8),
                  shape: BoxShape.circle,
                ),
              ),
              if (label != 'تم الوصول للموقع')
                Container(
                    width: 2, height: 20, color: const Color(0xFFD9E5E8)),
            ],
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: done
                  ? const Color(0xFF264653)
                  : const Color(0xFF9A9A9A),
              fontWeight:
                  done ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          if (value.isNotEmpty) ...[
            const Spacer(),
            Text(value,
                style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF1FA779),
                    fontWeight: FontWeight.w600)),
          ],
        ],
      ),
    );
  }

  void _showAcceptedDialog(Map<String, dynamic> driver) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle,
                  color: Color(0xFF1FA779), size: 60),
              const SizedBox(height: 12),
              Text(
                'تم قبول الكابتن ${driver['name']}',
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF264653)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'سيصل خلال ${driver['eta']}',
                style: const TextStyle(
                    fontSize: 13, color: Color(0xFF9A9A9A)),
              ),
            ],
          ),
          actions: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1FA779),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text('حسناً',
                    style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

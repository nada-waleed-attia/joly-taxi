import 'package:flutter/material.dart';
import 'driver_trip_details_screen.dart';

class DriverAvailableTripsScreen extends StatefulWidget {
  const DriverAvailableTripsScreen({super.key});

  @override
  State<DriverAvailableTripsScreen> createState() =>
      _DriverAvailableTripsScreenState();
}

class _DriverAvailableTripsScreenState
    extends State<DriverAvailableTripsScreen> {
  bool _autoAccept = true;

  final List<Map<String, dynamic>> _trips = [
    {
      'id': '1',
      'clientName': 'علي حسين',
      'rating': 4.8,
      'trips': 114,
      'carType': 'تكييف',
      'fromA': 'النزهة',
      'distanceA': '2 كم',
      'timeA': '3 دقائق',
      'toB': 'المطار',
      'distanceB': '16 كم',
      'timeB': '30 دقيقة',
      'notes': 'لا شبكة كبيرة مع كرسي اطفال',
      'price': 200,
      'suggestedPrice': 250,
      'status': 'new',
    },
    {
      'id': '2',
      'clientName': 'علي حسين',
      'rating': 4.8,
      'trips': 114,
      'carType': 'تكييف',
      'fromA': 'النزهة',
      'distanceA': '2 كم',
      'timeA': '7 دقائق',
      'toB': 'المطار',
      'distanceB': '16 كم',
      'timeB': '30 دقيقة',
      'notes': 'لا شبكة كبيرة مع كرسي اطفال',
      'price': 200,
      'suggestedPrice': 250,
      'status': 'new',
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
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                child: Column(
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF7F9FC),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.arrow_back_ios_new,
                                size: 18, color: Color(0xFF264653)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'الرحلات المتوفرة',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF264653),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1FA779),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.circle,
                                  color: Colors.white, size: 8),
                              const SizedBox(width: 4),
                              const Text('متاح',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Auto accept toggle
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F9FC),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Switch(
                            value: _autoAccept,
                            onChanged: (v) =>
                                setState(() => _autoAccept = v),
                            activeColor: const Color(0xFF1FA779),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                          const SizedBox(width: 6),
                          const Expanded(
                            child: Text(
                              'تفعيل اشعارات الرحلات',
                              style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF264653),
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ── List ──
              Expanded(
                child: _trips.isEmpty
                    ? _buildEmpty()
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _trips.length,
                        itemBuilder: (context, i) =>
                            _buildTripCard(_trips[i]),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.directions_car_outlined,
              size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text('لا توجد رحلات متاحة الآن',
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildTripCard(Map<String, dynamic> trip) {
    final TextEditingController _priceController =
        TextEditingController(text: trip['suggestedPrice'].toString());

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
          // بيانات العميل
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F6EC),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text('جديد',
                      style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF1FA779),
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 8),
                const Text('بيانات العميل',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF264653))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFEFEF),
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: const Color(0xFFF2B90F), width: 2),
                  ),
                  child: const Icon(Icons.person,
                      size: 24, color: Color(0xFF264653)),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(trip['clientName'],
                        style: const TextStyle(
                            fontSize: 14,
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
                                color: Color(0xFF264653),
                                fontWeight: FontWeight.w600)),
                        Text('  •  ${trip['trips']} رحلة',
                            style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF9A9A9A))),
                      ],
                    ),
                    Text(trip['carType'],
                        style: const TextStyle(
                            fontSize: 11, color: Color(0xFF9A9A9A))),
                  ],
                ),
              ],
            ),
          ),

          const Divider(height: 20, indent: 14, endIndent: 14),

          // الوجهة والمسافة
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('الوجهة والمسافة',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF264653))),
                const SizedBox(height: 8),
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
                _buildLocationChip(
                    Icons.location_on, trip['fromA'], const Color(0xFF1E8BC3)),
                const SizedBox(height: 6),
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

          const Divider(height: 20, indent: 14, endIndent: 14),

          // ملاحظات
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                const Icon(Icons.info_outline,
                    size: 14, color: Color(0xFF9A9A9A)),
                const SizedBox(width: 6),
                const Text('ملاحظات  ',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF264653))),
                Expanded(
                  child: Text(trip['notes'],
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF9A9A9A)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
          ),

          const Divider(height: 20, indent: 14, endIndent: 14),

          // السعر + زراير
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('السعر',
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF264653))),
                    Row(
                      children: [
                        const Text('سعر الرحلة  ',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xFF9A9A9A))),
                        Text('${trip['price']}',
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFE74C3C))),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    // زرار قبول
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  DriverTripDetailsScreen(trip: trip),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1FA779),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                          padding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('قبول',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // حقل تعديل السعر
                    Container(
                      width: 70,
                      height: 44,
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: const Color(0xFFD9E5E8)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        controller: _priceController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF264653)),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // زرار إرسال عرض
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'تم إرسال عرض السعر: ${_priceController.text} جنيه',
                              textDirection: TextDirection.rtl,
                            ),
                            backgroundColor: const Color(0xFF1E8BC3),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF2B90F),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                      ),
                      child: const Text('إرسال',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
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

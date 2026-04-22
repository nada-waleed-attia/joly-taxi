import 'package:flutter/material.dart';

class RatingsScreen extends StatefulWidget {
  const RatingsScreen({super.key});

  @override
  State<RatingsScreen> createState() => _RatingsScreenState();
}

class _RatingsScreenState extends State<RatingsScreen> {
  int _selectedTab = 0; // 0=الكل, 1=من العملاء, 2=من السائقين

  final List<Map<String, dynamic>> _allReviews = [
    {
      'name': 'أحمد محمود',
      'date': '١٥ يناير ٢٠٢٤',
      'route': 'من المطار إلى المعادي',
      'comment': 'سائق محترم جداً والسيارة نظيفة ووصل في الوقت المحدد',
      'rating': 5.0,
      'type': 'عميل',
    },
    {
      'name': 'محمد حسن',
      'date': '١٥ يناير ٢٠٢٤',
      'route': 'من وسط البلد إلى مدينة نصر',
      'comment': 'عميل ممتاز، ملتزم بالمواعيد وراقي في التعامل',
      'rating': 5.0,
      'type': 'سائق',
    },
    {
      'name': 'ليلى أحمد',
      'date': '١٢ يناير ٢٠٢٤',
      'route': 'من المهندسين إلى الهرم',
      'comment': 'الرحلة كانت جيدة لكن تأخر قليلاً',
      'rating': 3.0,
      'type': 'عميل',
    },
    {
      'name': 'كريم سامي',
      'date': '١٠ يناير ٢٠٢٤',
      'route': 'من مصر الجديدة إلى الزمالك',
      'comment': 'تجربة ممتازة، سأستخدم الخدمة مرة أخرى',
      'rating': 4.0,
      'type': 'عميل',
    },
    {
      'name': 'سارة علي',
      'date': '٨ يناير ٢٠٢٤',
      'route': 'من التجمع إلى وسط البلد',
      'comment': 'عميلة محترمة ومنضبطة',
      'rating': 5.0,
      'type': 'سائق',
    },
  ];

  List<Map<String, dynamic>> get _filteredReviews {
    if (_selectedTab == 0) return _allReviews;
    if (_selectedTab == 1)
      return _allReviews.where((r) => r['type'] == 'عميل').toList();
    return _allReviews.where((r) => r['type'] == 'سائق').toList();
  }

  double get _avgRating {
    if (_allReviews.isEmpty) return 0;
    final sum =
        _allReviews.fold<double>(0, (s, r) => s + (r['rating'] as double));
    return sum / _allReviews.length;
  }

  int get _percentage => ((_avgRating / 5) * 100).round();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F9FC),
        body: SafeArea(
          child: Column(
            children: [
              // ── AppBar ──
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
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
                        const Expanded(
                          child: Center(
                            child: Text(
                              'التقييمات',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF264653),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 36),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // ── Rating summary card ──
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFBEE),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: const Color(0xFFF2B90F).withOpacity(0.3)),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                _avgRating.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontSize: 42,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFF2B90F),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '($_percentage%)',
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Color(0xFFF2B90F),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          _buildStars(_avgRating, size: 32),
                          const SizedBox(height: 8),
                          Text(
                            'بناءً على ${_allReviews.length} تقييم',
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF9A9A9A),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // ── Tabs ──
                    Row(
                      children: [
                        _buildTab('الكل (${_allReviews.length})', 0),
                        const SizedBox(width: 8),
                        _buildTab(
                            'من العملاء (${_allReviews.where((r) => r['type'] == 'عميل').length})',
                            1),
                        const SizedBox(width: 8),
                        _buildTab(
                            'من السائقين (${_allReviews.where((r) => r['type'] == 'سائق').length})',
                            2),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),

              // ── Reviews list ──
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filteredReviews.length,
                  itemBuilder: (context, index) =>
                      _buildReviewCard(_filteredReviews[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String label, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFFFF3C4)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFF2B90F)
                : const Color(0xFFD9E5E8),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight:
                isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected
                ? const Color(0xFF264653)
                : const Color(0xFF9A9A9A),
          ),
        ),
      ),
    );
  }

  Widget _buildReviewCard(Map<String, dynamic> review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.04),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // اسم + تاريخ + نوع
          Row(
            children: [
              Expanded(
                child: Text(
                  review['name'],
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF264653),
                  ),
                ),
              ),
              Text(
                review['date'],
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFF9A9A9A)),
              ),
            ],
          ),
          const SizedBox(height: 6),

          // نوع (عميل/سائق) + نجوم
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: review['type'] == 'عميل'
                      ? const Color(0xFFE3F6EC)
                      : const Color(0xFFE8F3F6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  review['type'],
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: review['type'] == 'عميل'
                        ? const Color(0xFF1FA779)
                        : const Color(0xFF1E8BC3),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                review['rating'].toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF264653),
                ),
              ),
              const SizedBox(width: 4),
              _buildStars(review['rating'], size: 14),
            ],
          ),
          const SizedBox(height: 8),

          // المسار
          Row(
            children: [
              const Icon(Icons.location_on,
                  size: 13, color: Color(0xFFF2B90F)),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  review['route'],
                  style: const TextStyle(
                      fontSize: 12, color: Color(0xFF1E8BC3)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // التعليق
          Text(
            review['comment'],
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF264653),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStars(double rating, {double size = 20}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < rating.floor()) {
          return Icon(Icons.star, color: const Color(0xFFF2B90F), size: size);
        } else if (i < rating) {
          return Icon(Icons.star_half,
              color: const Color(0xFFF2B90F), size: size);
        } else {
          return Icon(Icons.star_border,
              color: const Color(0xFFF2B90F), size: size);
        }
      }),
    );
  }
}

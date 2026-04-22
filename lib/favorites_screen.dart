import 'package:flutter/material.dart';

class FavoritesScreen extends StatefulWidget {
  final Set<String> favorites;
  final void Function(String) onRemove;

  const FavoritesScreen({
    super.key,
    required this.favorites,
    required this.onRemove,
  });

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List<String> _localFavorites;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _localFavorites = List.from(widget.favorites);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _remove(String title) {
    setState(() => _localFavorites.remove(title));
    widget.onRemove(title);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F9FC),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Back + title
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
                        const Text(
                          'الرحلات المفضلة',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF264653),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.only(right: 44),
                      child: Text(
                        'لديك ${_localFavorites.length} رحلة محفوظة',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF9A9A9A),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Tabs
                    TabBar(
                      controller: _tabController,
                      labelColor: const Color(0xFF264653),
                      unselectedLabelColor: const Color(0xFF9A9A9A),
                      labelStyle: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 13),
                      unselectedLabelStyle:
                          const TextStyle(fontSize: 13),
                      indicator: BoxDecoration(
                        color: const Color(0xFFFFF3C4),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      indicatorSize: TabBarIndicatorSize.tab,
                      dividerColor: Colors.transparent,
                      tabs: const [
                        Tab(text: 'المستخدمة مؤخراً'),
                        Tab(text: 'الأكثر استخداماً'),
                      ],
                    ),
                    const SizedBox(height: 4),
                  ],
                ),
              ),

              // ── Body ──
              Expanded(
                child: _localFavorites.isEmpty
                    ? _buildEmpty()
                    : TabBarView(
                        controller: _tabController,
                        children: [
                          _buildList(_localFavorites),
                          _buildList(
                              List.from(_localFavorites.reversed)),
                        ],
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
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: const Color(0xFFFFE0E0),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(Icons.favorite_border,
                size: 44, color: Colors.red),
          ),
          const SizedBox(height: 18),
          const Text(
            'لا توجد رحلات في المفضلة',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF264653),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'اضغط على القلب بجانب أي رحلة لإضافتها',
            style: TextStyle(fontSize: 13, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }

  Widget _buildList(List<String> items) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) => _buildTripCard(context, items[index]),
    );
  }

  Widget _buildTripCard(BuildContext context, String title) {
    // نقسم العنوان لو فيه "إلى"
    final parts = title.split(' إلى ');
    final from = parts.isNotEmpty ? parts[0] : title;
    final to = parts.length > 1 ? parts[1] : '';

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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // المعلومات
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // اسم الرحلة + 3 نقاط
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF264653),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _showOptions(context, title),
                      child: const Icon(Icons.more_vert,
                          color: Color(0xFF9A9A9A), size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // من A
                Row(
                  children: [
                    const Text('من A  ',
                        style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF9A9A9A))),
                    Expanded(
                      child: Text(
                        from,
                        style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF264653),
                            fontWeight: FontWeight.w500),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // الى B
                if (to.isNotEmpty)
                  Row(
                    children: [
                      const Text('الى B  ',
                          style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFF9A9A9A))),
                      Expanded(
                        child: Text(
                          to,
                          style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF264653),
                              fontWeight: FontWeight.w500),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 10),
                // وقت + سعر
                Row(
                  children: [
                    const Icon(Icons.access_time,
                        size: 14, color: Color(0xFF9A9A9A)),
                    const SizedBox(width: 4),
                    const Text('25 دقيقة',
                        style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF9A9A9A))),
                    const SizedBox(width: 14),
                    const Icon(Icons.monetization_on,
                        size: 14, color: Color(0xFFF2B90F)),
                    const SizedBox(width: 4),
                    const Text('متوسط 85 ج.م',
                        style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF9A9A9A))),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // صورة placeholder
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F3F6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.map_outlined,
                color: Color(0xFF1E8BC3), size: 32),
          ),
        ],
      ),
    );
  }

  void _showOptions(BuildContext context, String title) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: const Text('إزالة من المفضلة',
                    style: TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  _remove(title);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('تمت الإزالة من المفضلة',
                          textDirection: TextDirection.rtl),
                      backgroundColor: Colors.grey[700],
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.share_outlined,
                    color: Color(0xFF264653)),
                title: const Text('مشاركة الرحلة'),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

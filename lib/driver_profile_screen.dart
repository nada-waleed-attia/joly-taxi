import 'package:flutter/material.dart';

class DriverProfileScreen extends StatefulWidget {
  const DriverProfileScreen({super.key});

  @override
  State<DriverProfileScreen> createState() => _DriverProfileScreenState();
}

class _DriverProfileScreenState extends State<DriverProfileScreen> {
  bool _isEditing = false;
  bool _isAvailable = true;

  final _nameController = TextEditingController(text: 'محمد السيد');
  final _phoneController = TextEditingController(text: '01098765432');
  final _emailController = TextEditingController(text: 'driver@example.com');
  final _carModelController = TextEditingController(text: 'تويوتا كورولا 2022');
  final _carColorController = TextEditingController(text: 'أبيض');
  final _plateController = TextEditingController(text: 'أ ب ج - ١٢٣٤');
  final _licenseController = TextEditingController(text: '٢٠٢٦/٠١/١٥');

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _carModelController.dispose();
    _carColorController.dispose();
    _plateController.dispose();
    _licenseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F9FC),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // ── Header ──
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: Column(
                    children: [
                      // AppBar row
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
                                'ملف السائق',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF264653),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              if (_isEditing) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: const Text(
                                      'تم حفظ البيانات ✅',
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(fontWeight: FontWeight.w600),
                                    ),
                                    backgroundColor: const Color(0xFF1FA779),
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12)),
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              }
                              setState(() => _isEditing = !_isEditing);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: _isEditing
                                    ? const Color(0xFF1FA779)
                                    : const Color(0xFFFFF3C4),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                _isEditing ? 'حفظ' : 'تعديل',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: _isEditing
                                      ? Colors.white
                                      : const Color(0xFF264653),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // ── Avatar + availability ──
                      Stack(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFEFEFEF),
                              border: Border.all(
                                  color: _isAvailable
                                      ? const Color(0xFF1FA779)
                                      : Colors.grey,
                                  width: 3),
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/joly.png',
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.person,
                                  size: 50,
                                  color: Color(0xFF264653),
                                ),
                              ),
                            ),
                          ),
                          if (_isEditing)
                            Positioned(
                              bottom: 0,
                              left: 0,
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFF2B90F),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.camera_alt,
                                    size: 16, color: Colors.white),
                              ),
                            ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: _isAvailable
                                    ? const Color(0xFF1FA779)
                                    : Colors.grey,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: Colors.white, width: 2),
                              ),
                              child: const SizedBox(width: 8, height: 8),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _nameController.text,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF264653),
                        ),
                      ),
                      const SizedBox(height: 6),
                      // حالة التوفر
                      GestureDetector(
                        onTap: () =>
                            setState(() => _isAvailable = !_isAvailable),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: _isAvailable
                                ? const Color(0xFFE3F6EC)
                                : const Color(0xFFF0F0F0),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: _isAvailable
                                      ? const Color(0xFF1FA779)
                                      : Colors.grey,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _isAvailable ? 'متاح الآن' : 'غير متاح',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _isAvailable
                                      ? const Color(0xFF1FA779)
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Stats ──
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.04),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      _buildStat('١٢٠', 'رحلة', Icons.directions_car,
                          const Color(0xFF1E8BC3)),
                      _buildDivider(),
                      _buildStat('٤.٩', 'تقييم', Icons.star,
                          const Color(0xFFF2B90F)),
                      _buildDivider(),
                      _buildStat('٩٨%', 'قبول', Icons.check_circle_outline,
                          const Color(0xFF1FA779)),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── البيانات الشخصية ──
                      _buildSectionTitle('البيانات الشخصية'),
                      _buildField(
                        icon: Icons.person_outline,
                        iconColor: const Color(0xFF1E8BC3),
                        label: 'الاسم الكامل',
                        controller: _nameController,
                        enabled: _isEditing,
                      ),
                      _buildField(
                        icon: Icons.phone_outlined,
                        iconColor: const Color(0xFF1FA779),
                        label: 'رقم الهاتف',
                        controller: _phoneController,
                        enabled: _isEditing,
                        keyboardType: TextInputType.phone,
                      ),
                      _buildField(
                        icon: Icons.email_outlined,
                        iconColor: const Color(0xFFF2B90F),
                        label: 'البريد الإلكتروني',
                        controller: _emailController,
                        enabled: _isEditing,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 8),

                      // ── بيانات السيارة ──
                      _buildSectionTitle('بيانات السيارة'),
                      _buildField(
                        icon: Icons.directions_car_outlined,
                        iconColor: const Color(0xFF9B59B6),
                        label: 'موديل السيارة',
                        controller: _carModelController,
                        enabled: _isEditing,
                      ),
                      _buildField(
                        icon: Icons.color_lens_outlined,
                        iconColor: const Color(0xFF1E8BC3),
                        label: 'لون السيارة',
                        controller: _carColorController,
                        enabled: _isEditing,
                      ),
                      _buildField(
                        icon: Icons.confirmation_number_outlined,
                        iconColor: const Color(0xFFE74C3C),
                        label: 'رقم اللوحة',
                        controller: _plateController,
                        enabled: _isEditing,
                      ),
                      const SizedBox(height: 8),

                      // ── الوثائق ──
                      _buildSectionTitle('الوثائق'),
                      _buildField(
                        icon: Icons.badge_outlined,
                        iconColor: const Color(0xFF1FA779),
                        label: 'انتهاء الرخصة',
                        controller: _licenseController,
                        enabled: _isEditing,
                      ),
                      _buildDocItem(
                        icon: Icons.description_outlined,
                        iconColor: const Color(0xFF1E8BC3),
                        title: 'رخصة القيادة',
                        status: 'موثق',
                        statusColor: const Color(0xFF1FA779),
                      ),
                      _buildDocItem(
                        icon: Icons.car_repair,
                        iconColor: const Color(0xFFF2B90F),
                        title: 'استمارة السيارة',
                        status: 'موثق',
                        statusColor: const Color(0xFF1FA779),
                      ),
                      _buildDocItem(
                        icon: Icons.security_outlined,
                        iconColor: const Color(0xFF9B59B6),
                        title: 'التأمين',
                        status: 'قيد المراجعة',
                        statusColor: const Color(0xFFF2B90F),
                      ),
                      const SizedBox(height: 16),

                      // ── الأرباح ──
                      _buildSectionTitle('الأرباح'),
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF1E8BC3), Color(0xFF1FA779)],
                            begin: Alignment.centerRight,
                            end: Alignment.centerLeft,
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text('إجمالي الأرباح',
                                    style: TextStyle(
                                        color: Colors.white70, fontSize: 12)),
                                SizedBox(height: 4),
                                Text('٤٨٥٠ جنيه',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    )),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: const [
                                Text('هذا الشهر',
                                    style: TextStyle(
                                        color: Colors.white70, fontSize: 12)),
                                SizedBox(height: 4),
                                Text('١٢٠٠ جنيه',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    )),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStat(
      String value, String label, IconData icon, Color color) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF264653))),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  fontSize: 12, color: Color(0xFF9A9A9A))),
        ],
      ),
    );
  }

  Widget _buildDivider() => Container(
      width: 1, height: 50, color: const Color(0xFFEEEEEE));

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, right: 4),
      child: Text(title,
          style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF9A9A9A))),
    );
  }

  Widget _buildField({
    required IconData icon,
    required Color iconColor,
    required String label,
    required TextEditingController controller,
    required bool enabled,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: enabled
              ? const Color(0xFFF2B90F)
              : const Color(0xFFEEEEEE),
          width: enabled ? 1.5 : 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.03),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 11, color: Color(0xFF9A9A9A))),
                TextField(
                  controller: controller,
                  enabled: enabled,
                  keyboardType: keyboardType,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF264653),
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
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
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: iconColor, size: 19),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF264653))),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(status,
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: statusColor)),
          ),
        ],
      ),
    );
  }
}

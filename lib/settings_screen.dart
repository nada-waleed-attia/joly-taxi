import 'package:flutter/material.dart';
import 'client_profile_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  String _selectedLanguage = 'العربية';

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F9FC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'الاعدادات',
            style: TextStyle(
              color: Color(0xFF264653),
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F9FC),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.arrow_back_ios_new,
                  size: 18, color: Color(0xFF264653)),
            ),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ── الحساب ──
            _buildSectionTitle('الحساب'),
            _buildSettingItem(
              icon: Icons.person_outline,
              iconColor: const Color(0xFF1E8BC3),
              title: 'الملف الشخصي للعميل',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const ClientProfileScreen()),
              ),
            ),
            _buildSettingItem(
              icon: Icons.dashboard_outlined,
              iconColor: const Color(0xFFF2B90F),
              title: 'واجهة الرحلات للسائق',
              onTap: () => _showComingSoon(context),
            ),
            const SizedBox(height: 16),

            // ── الرحلات ──
            _buildSectionTitle('الرحلات'),
            _buildSettingItem(
              icon: Icons.receipt_long_outlined,
              iconColor: const Color(0xFF9B59B6),
              title: 'تقرير الرحلات',
              onTap: () => _showComingSoon(context),
            ),
            _buildSettingItem(
              icon: Icons.map_outlined,
              iconColor: const Color(0xFFE74C3C),
              title: 'خريطة الرحلات',
              onTap: () => _showComingSoon(context),
            ),
            _buildSettingItem(
              icon: Icons.card_giftcard_outlined,
              iconColor: const Color(0xFF1E8BC3),
              title: 'انشاء كود مندوب',
              onTap: () => _showComingSoon(context),
            ),
            const SizedBox(height: 16),

            // ── التفضيلات ──
            _buildSectionTitle('التفضيلات'),
            _buildToggleItem(
              icon: Icons.notifications_outlined,
              iconColor: const Color(0xFFF2B90F),
              title: 'الاشعارات',
              value: _notificationsEnabled,
              onChanged: (val) =>
                  setState(() => _notificationsEnabled = val),
            ),
            _buildLanguageItem(),
            const SizedBox(height: 16),

            // ── الدعم ──
            _buildSectionTitle('الدعم'),
            _buildSettingItem(
              icon: Icons.headset_mic_outlined,
              iconColor: const Color(0xFF1FA779),
              title: 'تواصل معنا',
              onTap: () => _showComingSoon(context),
            ),
            _buildSettingItem(
              icon: Icons.description_outlined,
              iconColor: const Color(0xFF264653),
              title: 'الشروط والاحكام',
              onTap: () => _showComingSoon(context),
            ),
            _buildSettingItem(
              icon: Icons.privacy_tip_outlined,
              iconColor: const Color(0xFF9B59B6),
              title: 'سياسة الخصوصية',
              onTap: () => _showComingSoon(context),
            ),
            const SizedBox(height: 16),

            // ── تسجيل الخروج ──
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 24),
              child: ElevatedButton.icon(
                onPressed: () => _showLogoutDialog(context),
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  'تسجيل الخروج',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE74C3C),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, right: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: Color(0xFF9A9A9A),
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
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
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF264653),
                ),
              ),
            ),
            const Icon(Icons.arrow_back_ios,
                size: 14, color: Color(0xFF9A9A9A)),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF264653),
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF1FA779),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageItem() {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF1E8BC3).withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.language,
                color: Color(0xFF1E8BC3), size: 20),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'اللغة',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF264653),
              ),
            ),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedLanguage,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF9A9A9A),
                fontWeight: FontWeight.w500,
              ),
              icon: const Icon(Icons.arrow_back_ios,
                  size: 14, color: Color(0xFF9A9A9A)),
              items: ['العربية', 'English']
                  .map((lang) => DropdownMenuItem(
                        value: lang,
                        child: Text(lang),
                      ))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedLanguage = val);
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'قريباً ✨',
          textDirection: TextDirection.rtl,
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF264653),
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text(
            'تسجيل الخروج',
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Color(0xFF264653)),
          ),
          content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء',
                  style: TextStyle(color: Color(0xFF9A9A9A))),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE74C3C),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: const Text('خروج',
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

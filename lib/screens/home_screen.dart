import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:mesook_mobile/providers/auth_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.title});

  final String title;

  static const List<_QuickMenuItem> _menuItems = [
    _QuickMenuItem(
      label: 'สมาชิก',
      icon: Icons.people_alt_rounded,
      color: Color(0xFF8B5CF6),
    ),
    _QuickMenuItem(
      label: 'นัดหมาย',
      icon: Icons.event_note_rounded,
      color: Color(0xFFEC4899),
    ),
    _QuickMenuItem(
      label: 'ยา',
      icon: Icons.medication_rounded,
      color: Color(0xFF06B6D4),
    ),
    _QuickMenuItem(
      label: 'รายงาน',
      icon: Icons.insert_chart_rounded,
      color: Color(0xFFF59E0B),
    ),
    _QuickMenuItem(
      label: 'ดูแล',
      icon: Icons.volunteer_activism_rounded,
      color: Color(0xFF10B981),
    ),
    _QuickMenuItem(
      label: 'ตั้งค่า',
      icon: Icons.settings_rounded,
      color: Color(0xFF6366F1),
    ),
  ];

  static const List<_AnnouncementItem> _announcements = [
    _AnnouncementItem(
      title: 'แจ้งกำหนดตรวจสุขภาพประจำเดือน',
      subtitle: 'สำหรับสมาชิกกลุ่มครอบครัวและผู้สูงอายุในชุมชน',
      date: '19 มี.ค. 2026',
      color: Color(0xFFF3E8FF),
    ),
    _AnnouncementItem(
      title: 'คลินิกให้คำปรึกษาออนไลน์เปิดให้บริการ',
      subtitle: 'สามารถจองเวลาเพื่อพูดคุยกับทีมดูแลสุขภาพได้แล้ว',
      date: '18 มี.ค. 2026',
      color: Color(0xFFFCE7F3),
    ),
    _AnnouncementItem(
      title: 'อัปเดตคู่มือการใช้ยาและการติดตามอาการ',
      subtitle: 'เนื้อหาใหม่สำหรับผู้ป่วยเรื้อรังและผู้ดูแล',
      date: '16 มี.ค. 2026',
      color: Color(0xFFE0F2FE),
    ),
    _AnnouncementItem(
      title: 'กิจกรรม family wellness day สัปดาห์นี้',
      subtitle: 'ชวนทุกคนในครอบครัวเข้าร่วมกิจกรรมส่งเสริมสุขภาพ',
      date: '15 มี.ค. 2026',
      color: Color(0xFFECFCCB),
    ),
    _AnnouncementItem(
      title: 'เปิดรับอาสาดูแลชุมชนเพิ่มเติม',
      subtitle: 'ร่วมเป็นส่วนหนึ่งในการดูแลสมาชิกในพื้นที่ของคุณ',
      date: '14 มี.ค. 2026',
      color: Color(0xFFFFF7ED),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    const backgroundTop = Color(0xFFFFFCFF);
    const backgroundBottom = Color(0xFFF5F0FF);
    const titleColor = Color(0xFF3D2A63);
    const bodyColor = Color(0xFF7C6A9E);
    const surfaceColor = Colors.white;
    const borderColor = Color(0xFFEADCFD);

    return Scaffold(
      backgroundColor: backgroundTop,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          title,
          style: const TextStyle(
            color: titleColor,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          if (auth.status == AuthStatus.authenticated)
            IconButton(
              icon: const Icon(Icons.logout_rounded, color: titleColor),
              tooltip: 'Sign out',
              onPressed: () => context.read<AuthProvider>().signOut(),
            ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [backgroundTop, backgroundBottom],
          ),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ProfileCard(
                  titleColor: titleColor,
                  bodyColor: bodyColor,
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                ),
                const SizedBox(height: 24),
                _SectionHeader(
                  title: 'เมนูบริหาร',
                  subtitle: 'เครื่องมือสำหรับจัดการข้อมูลและการดูแลประจำวัน',
                  titleColor: titleColor,
                  bodyColor: bodyColor,
                ),
                const SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _menuItems.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.9,
                  ),
                  itemBuilder: (context, index) {
                    final item = _menuItems[index];
                    return _MenuButton(
                      item: item,
                      titleColor: titleColor,
                      surfaceColor: surfaceColor,
                      borderColor: borderColor,
                    );
                  },
                ),
                const SizedBox(height: 28),
                _SectionHeader(
                  title: 'ประกาศข่าวสาร',
                  subtitle: 'อัปเดตล่าสุดสำหรับสมาชิกและผู้ดูแล',
                  titleColor: titleColor,
                  bodyColor: bodyColor,
                ),
                const SizedBox(height: 16),
                ...List.generate(_announcements.length, (index) {
                  final item = _announcements[index];
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: index == _announcements.length - 1 ? 0 : 14,
                    ),
                    child: _AnnouncementCard(
                      item: item,
                      index: index,
                      titleColor: titleColor,
                      bodyColor: bodyColor,
                      borderColor: borderColor,
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({
    required this.titleColor,
    required this.bodyColor,
    required this.surfaceColor,
    required this.borderColor,
  });

  final Color titleColor;
  final Color bodyColor;
  final Color surfaceColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8B5CF6).withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFE9D5FF), Color(0xFFFCE7F3)],
                  ),
                ),
                child: const Icon(
                  Icons.person_rounded,
                  size: 42,
                  color: Color(0xFF7C3AED),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'นางสาว มีสุข ใจดี',
                      style: TextStyle(
                        color: titleColor,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Patient ID: MSK-2026-001',
                      style: TextStyle(
                        color: bodyColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: const [
                        _InfoChip(label: 'หญิง'),
                        _InfoChip(label: 'อายุ 32 ปี'),
                        _InfoChip(label: 'กรุงเทพฯ'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(color: Color(0xFFF1E8FF)),
          const SizedBox(height: 14),
          const Row(
            children: [
              Expanded(
                child: _ProfileInfoTile(
                  label: 'กรุ๊ปเลือด',
                  value: 'O+',
                  icon: Icons.bloodtype_rounded,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _ProfileInfoTile(
                  label: 'น้ำหนัก',
                  value: '58 กก.',
                  icon: Icons.monitor_weight_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: _ProfileInfoTile(
                  label: 'ผู้ดูแลหลัก',
                  value: 'คุณอารีย์',
                  icon: Icons.health_and_safety_rounded,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _ProfileInfoTile(
                  label: 'เบอร์ติดต่อ',
                  value: '08x-xxx-4567',
                  icon: Icons.call_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.titleColor,
    required this.bodyColor,
  });

  final String title;
  final String subtitle;
  final Color titleColor;
  final Color bodyColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: titleColor,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(color: bodyColor, fontSize: 14, height: 1.5),
        ),
      ],
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({
    required this.item,
    required this.titleColor,
    required this.surfaceColor,
    required this.borderColor,
  });

  final _QuickMenuItem item;
  final Color titleColor;
  final Color surfaceColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: item.color.withValues(alpha: 0.14),
            ),
            child: Icon(item.icon, color: item.color, size: 28),
          ),
          const SizedBox(height: 12),
          Text(
            item.label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: titleColor,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _AnnouncementCard extends StatelessWidget {
  const _AnnouncementCard({
    required this.item,
    required this.index,
    required this.titleColor,
    required this.bodyColor,
    required this.borderColor,
  });

  final _AnnouncementItem item;
  final int index;
  final Color titleColor;
  final Color bodyColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, index * 2),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: item.color,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF8B5CF6).withValues(alpha: 0.05),
              blurRadius: 18,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.campaign_rounded,
                color: Color(0xFF7C3AED),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      color: titleColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.subtitle,
                    style: TextStyle(
                      color: bodyColor,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item.date,
                    style: TextStyle(
                      color: bodyColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF5EEFF),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF6D4ACF),
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ProfileInfoTile extends StatelessWidget {
  const _ProfileInfoTile({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFBF8FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFEDE9FE),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF7C3AED), size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF8B7AAE),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF3D2A63),
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickMenuItem {
  const _QuickMenuItem({
    required this.label,
    required this.icon,
    required this.color,
  });

  final String label;
  final IconData icon;
  final Color color;
}

class _AnnouncementItem {
  const _AnnouncementItem({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.color,
  });

  final String title;
  final String subtitle;
  final String date;
  final Color color;
}

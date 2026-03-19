import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:mesook_mobile/providers/auth_provider.dart';
import 'package:mesook_mobile/screens/home_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  static const List<String> _titles = [
    'หน้าแรก',
    'ข่าวสาร',
    'บริการ',
    'โปรไฟล์',
  ];

  void _selectTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _showSosSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9DDFD),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'SOS Emergency',
                style: TextStyle(
                  color: Color(0xFF7F1D1D),
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'เมนูฉุกเฉินสำหรับติดต่อผู้ดูแล โรงพยาบาล หรือแจ้งเหตุเร่งด่วน',
                style: TextStyle(color: Color(0xFF7C6A9E), height: 1.5),
              ),
              const SizedBox(height: 20),
              const _EmergencyAction(
                icon: Icons.local_hospital_rounded,
                title: 'โทรหาโรงพยาบาล',
                subtitle: 'ติดต่อสายด่วนทางการแพทย์ทันที',
              ),
              const SizedBox(height: 12),
              const _EmergencyAction(
                icon: Icons.support_agent_rounded,
                title: 'แจ้งผู้ดูแลหลัก',
                subtitle: 'ส่งสัญญาณเตือนไปยังผู้ดูแลที่ลงทะเบียนไว้',
              ),
              const SizedBox(height: 12),
              const _EmergencyAction(
                icon: Icons.location_on_rounded,
                title: 'แชร์ตำแหน่งปัจจุบัน',
                subtitle: 'ส่งตำแหน่งล่าสุดเพื่อให้เข้าช่วยเหลือได้เร็วขึ้น',
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final pages = [
      const HomeScreen(title: 'หน้าแรก'),
      const _InfoPage(
        title: 'ข่าวสาร',
        subtitle: 'รวมประกาศ บทความสุขภาพ และอัปเดตจากทีมดูแล',
        icon: Icons.newspaper_rounded,
      ),
      const _InfoPage(
        title: 'บริการ',
        subtitle: 'เข้าถึงบริการทางการแพทย์ นัดหมาย และการติดตามผล',
        icon: Icons.medical_services_rounded,
      ),
      _ProfilePage(
        email: auth.user?.email,
        isBypassedSession: auth.isBypassedSession,
      ),
    ];

    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFFFFCFF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          _titles[_currentIndex],
          style: const TextStyle(
            color: Color(0xFF3D2A63),
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          if (auth.status == AuthStatus.authenticated)
            IconButton(
              icon: const Icon(Icons.logout_rounded, color: Color(0xFF3D2A63)),
              tooltip: 'Sign out',
              onPressed: () => context.read<AuthProvider>().signOut(),
            ),
        ],
      ),
      body: IndexedStack(index: _currentIndex, children: pages),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        width: 78,
        height: 78,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFB7185), Color(0xFFDC2626)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFDC2626).withValues(alpha: 0.36),
              blurRadius: 28,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: _showSosSheet,
          elevation: 0,
          backgroundColor: Colors.transparent,
          shape: const CircleBorder(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.sos_rounded, size: 30, color: Colors.white),
              SizedBox(height: 2),
              Text(
                'SOS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _BottomDock(
        currentIndex: _currentIndex,
        onTap: _selectTab,
      ),
    );
  }
}

class _BottomDock extends StatelessWidget {
  const _BottomDock({required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFEADCFD)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8B5CF6).withValues(alpha: 0.10),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _DockItem(
              label: 'หน้าแรก',
              icon: Icons.home_rounded,
              isActive: currentIndex == 0,
              onTap: () => onTap(0),
            ),
          ),
          Expanded(
            child: _DockItem(
              label: 'ข่าวสาร',
              icon: Icons.article_rounded,
              isActive: currentIndex == 1,
              onTap: () => onTap(1),
            ),
          ),
          const SizedBox(width: 78),
          Expanded(
            child: _DockItem(
              label: 'บริการ',
              icon: Icons.medical_services_rounded,
              isActive: currentIndex == 2,
              onTap: () => onTap(2),
            ),
          ),
          Expanded(
            child: _DockItem(
              label: 'โปรไฟล์',
              icon: Icons.person_rounded,
              isActive: currentIndex == 3,
              onTap: () => onTap(3),
            ),
          ),
        ],
      ),
    );
  }
}

class _DockItem extends StatelessWidget {
  const _DockItem({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final activeColor = isActive
        ? const Color(0xFF7C3AED)
        : const Color(0xFF8B7AAE);

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: activeColor, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: activeColor,
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoPage extends StatelessWidget {
  const _InfoPage({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFFCFF), Color(0xFFF5F0FF)],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 420),
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFFEADCFD)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5EEFF),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: const Color(0xFF7C3AED), size: 34),
                ),
                const SizedBox(height: 18),
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF3D2A63),
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF7C6A9E), height: 1.6),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage({required this.email, required this.isBypassedSession});

  final String? email;
  final bool isBypassedSession;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFFCFF), Color(0xFFF5F0FF)],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: const Color(0xFFEADCFD)),
              ),
              child: Column(
                children: [
                  Container(
                    width: 92,
                    height: 92,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Color(0xFFE9D5FF), Color(0xFFFCE7F3)],
                      ),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 46,
                      color: Color(0xFF7C3AED),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'บัญชีผู้ใช้งาน',
                    style: TextStyle(
                      color: Color(0xFF3D2A63),
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    email ??
                        (isBypassedSession
                            ? 'Temporary bypass session'
                            : 'ยังไม่มีข้อมูลผู้ใช้งาน'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF7C6A9E),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => context.read<AuthProvider>().signOut(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8B5CF6),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'ออกจากระบบ',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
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

class _EmergencyAction extends StatelessWidget {
  const _EmergencyAction({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7F7),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFFEE2E2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: const Color(0xFFDC2626)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF7F1D1D),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFFB45309),
                    height: 1.45,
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

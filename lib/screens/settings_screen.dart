import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool autoConnect = false;
  bool notifications = true;
  bool autoSwitch = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080D18),
      appBar: AppBar(
        title: const Text('تنظیمات'),
        backgroundColor: const Color(0xFF080D18),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'تنظیمات اتصال',
            style: TextStyle(
              color: Color(0xFF42B7FF),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _settingTile(
            icon: Icons.power_settings_new,
            title: 'اتصال خودکار',
            subtitle: 'اتصال هنگام باز شدن برنامه',
            value: autoConnect,
            onChanged: (value) {
              setState(() => autoConnect = value);
            },
          ),
          _settingTile(
            icon: Icons.swap_horiz,
            title: 'جابه‌جایی خودکار موتورها',
            subtitle: 'تغییر موتور هنگام قطع اتصال',
            value: autoSwitch,
            onChanged: (value) {
              setState(() => autoSwitch = value);
            },
          ),
          const Divider(color: Colors.white12, height: 35),
          const Text(
            'تنظیمات عمومی',
            style: TextStyle(
              color: Color(0xFF42B7FF),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _settingTile(
            icon: Icons.notifications_outlined,
            title: 'اعلان‌ها',
            subtitle: 'نمایش اعلان‌های وضعیت اتصال',
            value: notifications,
            onChanged: (value) {
              setState(() => notifications = value);
            },
          ),
          const Divider(color: Colors.white12, height: 35),
          ListTile(
            leading: const Icon(
              Icons.info_outline,
              color: Color(0xFF42B7FF),
            ),
            title: const Text(
              'درباره MobVpn',
              style: TextStyle(color: Colors.white),
            ),
            subtitle: const Text(
              'نسخه 1.0.0',
              style: TextStyle(color: Colors.white54),
            ),
          ),
        ],
      ),
    );
  }

  Widget _settingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      secondary: Icon(icon, color: const Color(0xFF42B7FF)),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: Colors.white54),
      ),
      value: value,
      activeTrackColor: const Color(0xFF168BFF),
      onChanged: onChanged,
    );
  }
}

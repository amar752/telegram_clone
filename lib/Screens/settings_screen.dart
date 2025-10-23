import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: const Color(0xFF0088CC),
                  child: const Text(
                    'U',
                    style: TextStyle(fontSize: 32, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'User Name',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '+1 234 567 8900',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.qr_code, color: Color(0xFF0088CC)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSection([
            _buildSettingItem(Icons.person, 'Account', () {}),
            _buildSettingItem(Icons.lock, 'Privacy and Security', () {}),
            _buildSettingItem(Icons.notifications, 'Notifications', () {}),
            _buildSettingItem(Icons.data_usage, 'Data and Storage', () {}),
          ]),
          const SizedBox(height: 24),
          _buildSection([
            _buildSettingItem(Icons.brush, 'Appearance', () {}),
            _buildSettingItem(Icons.language, 'Language', () {}),
            _buildSettingItem(Icons.help, 'Help', () {}),
          ]),
          const SizedBox(height: 24),
          _buildSection([
            _buildSettingItem(Icons.star, 'Telegram Premium', () {}),
          ]),
        ],
      ),
    );
  }

  Widget _buildSection(List<Widget> items) {
    return Container(
      color: Colors.white,
      child: Column(children: items),
    );
  }

  Widget _buildSettingItem(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey[700]),
            const SizedBox(width: 32),
            Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}

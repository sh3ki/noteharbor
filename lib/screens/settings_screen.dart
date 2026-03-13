import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _notifications = true;
  bool _autoSave = true;
  bool _compactView = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const SizedBox(height: 24),
          // Profile
          Center(
            child: Column(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  width: 84,
                  height: 84,
                  color: AppTheme.divider,
                  child: Image.network(
                    'https://i.pravatar.cc/300?img=12',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.person_rounded, size: 42, color: AppTheme.textSecondary),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text('John Doe', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
              const SizedBox(height: 4),
              const Text('john.doe@email.com', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
            ]),
          ),
          const SizedBox(height: 32),

          _sectionHeader('Preferences'),
          _switchTile(Icons.dark_mode_rounded, 'Dark Mode', 'Switch to dark theme', _darkMode, (v) => setState(() => _darkMode = v)),
          _switchTile(Icons.notifications_rounded, 'Notifications', 'Get reminders for notes', _notifications, (v) => setState(() => _notifications = v)),
          _switchTile(Icons.save_rounded, 'Auto-Save', 'Save notes automatically', _autoSave, (v) => setState(() => _autoSave = v)),
          _switchTile(Icons.view_compact_rounded, 'Compact View', 'Show smaller note cards', _compactView, (v) => setState(() => _compactView = v)),

          const SizedBox(height: 24),
          _sectionHeader('Data'),
          _actionTile(Icons.upload_rounded, 'Export Notes', () {}),
          _actionTile(Icons.download_rounded, 'Import Notes', () {}),
          _actionTile(Icons.delete_sweep_rounded, 'Clear Trash', () {}),

          const SizedBox(height: 24),
          _sectionHeader('About'),
          _actionTile(Icons.info_outline_rounded, 'Version 1.0.0', null),
          _actionTile(Icons.privacy_tip_rounded, 'Privacy Policy', () {}),
          _actionTile(Icons.description_rounded, 'Terms of Service', () {}),

          const SizedBox(height: 32),
          const Center(child: AppLogo(height: 34)),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
    child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.textSecondary, letterSpacing: 1)),
  );

  Widget _switchTile(IconData icon, String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primary),
      title: Text(title, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
      trailing: Switch(value: value, onChanged: onChanged, activeColor: AppTheme.primary),
    );
  }

  Widget _actionTile(IconData icon, String title, VoidCallback? onTap) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primary),
      title: Text(title, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w500)),
      trailing: onTap != null ? const Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary) : null,
      onTap: onTap,
    );
  }
}

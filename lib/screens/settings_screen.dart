import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _autoSave = true;
  bool _cloudSync = true;
  bool _biometric = false;
  String _fontSize = 'Medium';
  String _defaultFolder = 'Personal';
  String _sortBy = 'Updated';

  @override
  Widget build(BuildContext context) {
    final totalNotes =
        MockData.notes.where((n) => !n.isArchived).length;
    final pinnedNotes = MockData.pinnedNotes.length;
    final totalFolders = MockData.folders.length;
    final totalWords = MockData.notes
        .fold(0, (s, n) => s + n.wordCount);

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: const Text(
          'Settings',
          style: TextStyle(
            fontFamily: 'Lato',
            fontWeight: FontWeight.w900,
            fontSize: 22,
            color: AppTheme.textPrimary,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Profile card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primary, AppTheme.primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primary.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: Colors.white.withOpacity(0.5), width: 2),
                  ),
                  child: const Center(
                    child: Text('JR',
                        style: TextStyle(
                          fontFamily: 'Lato',
                          fontWeight: FontWeight.w900,
                          fontSize: 20,
                          color: Colors.white,
                        )),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Jordan',
                          style: TextStyle(
                            fontFamily: 'Lato',
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            color: Colors.white,
                          )),
                      const Text('jordan@example.com',
                          style: TextStyle(
                            fontFamily: 'Lato',
                            fontSize: 12,
                            color: Colors.white70,
                          )),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text('✍️ Pro Writer',
                            style: TextStyle(
                              fontFamily: 'Lato',
                              fontSize: 11,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            )),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_rounded,
                      color: Colors.white, size: 20),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Stats row
          Row(
            children: [
              _StatBox(
                  value: '$totalNotes',
                  label: 'Notes',
                  color: AppTheme.primary),
              const SizedBox(width: 10),
              _StatBox(
                  value: '$pinnedNotes',
                  label: 'Pinned',
                  color: AppTheme.secondary),
              const SizedBox(width: 10),
              _StatBox(
                  value: '$totalFolders',
                  label: 'Folders',
                  color: AppTheme.accent),
              const SizedBox(width: 10),
              _StatBox(
                  value: '${(totalWords / 1000).toStringAsFixed(1)}k',
                  label: 'Words',
                  color: const Color(0xFF6366F1)),
            ],
          ),

          const SizedBox(height: 24),

          // Writing settings
          _SectionHeader('Writing'),
          _SettingsCard(children: [
            _SelectSetting(
              icon: Icons.text_fields_rounded,
              color: AppTheme.primary,
              label: 'Font Size',
              value: _fontSize,
              options: ['Small', 'Medium', 'Large'],
              onChanged: (v) => setState(() => _fontSize = v),
            ),
            const Divider(
                height: 1, color: AppTheme.divider, indent: 48),
            _SelectSetting(
              icon: Icons.folder_outlined,
              color: const Color(0xFF3B82F6),
              label: 'Default Folder',
              value: _defaultFolder,
              options: ['Personal', 'Work', 'Ideas', 'Study'],
              onChanged: (v) => setState(() => _defaultFolder = v),
            ),
            const Divider(
                height: 1, color: AppTheme.divider, indent: 48),
            _SelectSetting(
              icon: Icons.sort_rounded,
              color: AppTheme.accent,
              label: 'Sort Notes By',
              value: _sortBy,
              options: ['Updated', 'Created', 'Title', 'Folder'],
              onChanged: (v) => setState(() => _sortBy = v),
            ),
          ]),

          const SizedBox(height: 16),

          // App settings
          _SectionHeader('App'),
          _SettingsCard(children: [
            _ToggleSetting(
              icon: Icons.dark_mode_outlined,
              color: const Color(0xFF6366F1),
              label: 'Dark Mode',
              subtitle: 'Switch to dark theme',
              value: _darkMode,
              onChanged: (v) => setState(() => _darkMode = v),
            ),
            const Divider(
                height: 1, color: AppTheme.divider, indent: 48),
            _ToggleSetting(
              icon: Icons.save_outlined,
              color: AppTheme.accent,
              label: 'Auto-Save',
              subtitle: 'Save notes automatically',
              value: _autoSave,
              onChanged: (v) => setState(() => _autoSave = v),
            ),
            const Divider(
                height: 1, color: AppTheme.divider, indent: 48),
            _ToggleSetting(
              icon: Icons.cloud_sync_outlined,
              color: const Color(0xFF3B82F6),
              label: 'Cloud Sync',
              subtitle: 'Sync across devices',
              value: _cloudSync,
              onChanged: (v) => setState(() => _cloudSync = v),
            ),
            const Divider(
                height: 1, color: AppTheme.divider, indent: 48),
            _ToggleSetting(
              icon: Icons.fingerprint_rounded,
              color: AppTheme.secondary,
              label: 'Biometric Lock',
              subtitle: 'Lock app with fingerprint',
              value: _biometric,
              onChanged: (v) => setState(() => _biometric = v),
            ),
          ]),

          const SizedBox(height: 16),

          // More
          _SectionHeader('More'),
          _SettingsCard(children: [
            _TapSetting(
              icon: Icons.backup_rounded,
              color: Colors.blueGrey,
              label: 'Export Notes',
              subtitle: 'Download as PDF or Markdown',
              onTap: () {},
            ),
            const Divider(
                height: 1, color: AppTheme.divider, indent: 48),
            _TapSetting(
              icon: Icons.help_outline_rounded,
              color: AppTheme.textSecondary,
              label: 'Help & Feedback',
              subtitle: 'Get support or share feedback',
              onTap: () {},
            ),
            const Divider(
                height: 1, color: AppTheme.divider, indent: 48),
            _TapSetting(
              icon: Icons.info_outline_rounded,
              color: AppTheme.textSecondary,
              label: 'About NoteHarbor',
              subtitle: 'Version 1.0.0',
              onTap: () {},
            ),
          ]),

          const SizedBox(height: 32),

          // Logo footer
          Center(
            child: Column(
              children: [
                const AppLogo(size: 40),
                const SizedBox(height: 8),
                Text(
                  'Made with ❤️ for writers',
                  style: TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 12,
                    color: AppTheme.textSecondary.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontFamily: 'Lato',
          fontWeight: FontWeight.w900,
          fontSize: 11,
          color: AppTheme.textSecondary,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.divider),
        boxShadow: [AppTheme.cardShadow],
      ),
      child: Column(children: children),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _StatBox(
      {required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(value,
                style: TextStyle(
                    fontFamily: 'Lato',
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                    color: color)),
            Text(label,
                style: const TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 10,
                    color: AppTheme.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class _ToggleSetting extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _ToggleSetting(
      {required this.icon,
      required this.color,
      required this.label,
      required this.subtitle,
      required this.value,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontFamily: 'Lato',
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: AppTheme.textPrimary)),
                Text(subtitle,
                    style: const TextStyle(
                        fontFamily: 'Lato',
                        fontSize: 11,
                        color: AppTheme.textSecondary)),
              ],
            ),
          ),
          Switch(
              value: value, onChanged: onChanged, activeColor: AppTheme.primary),
        ],
      ),
    );
  }
}

class _TapSetting extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String subtitle;
  final VoidCallback onTap;
  const _TapSetting(
      {required this.icon,
      required this.color,
      required this.label,
      required this.subtitle,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(
                          fontFamily: 'Lato',
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: AppTheme.textPrimary)),
                  Text(subtitle,
                      style: const TextStyle(
                          fontFamily: 'Lato',
                          fontSize: 11,
                          color: AppTheme.textSecondary)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                color: AppTheme.textSecondary, size: 20),
          ],
        ),
      ),
    );
  }
}

class _SelectSetting extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;
  const _SelectSetting(
      {required this.icon,
      required this.color,
      required this.label,
      required this.value,
      required this.options,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontFamily: 'Lato',
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: AppTheme.textPrimary)),
          ),
          DropdownButton<String>(
            value: value,
            underline: const SizedBox.shrink(),
            style: const TextStyle(
                fontFamily: 'Lato',
                fontSize: 13,
                color: AppTheme.primary,
                fontWeight: FontWeight.w600),
            items: options
                .map((o) => DropdownMenuItem(value: o, child: Text(o)))
                .toList(),
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ],
      ),
    );
  }
}

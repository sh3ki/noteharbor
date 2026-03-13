import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../data/note_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';
import '../widgets/note_card.dart';
import 'note_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pinned = NoteData.pinnedNotes;
    final recent = NoteData.notes.where((n) => !n.isPinned && !n.isArchived).toList();

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const AppLogo(height: 30),
        actions: [
          IconButton(icon: const Icon(Icons.sort_rounded), onPressed: () {}),
        ],
      ),
      body: ListView(padding: const EdgeInsets.symmetric(horizontal: 16), children: [
        // Stats row
        Row(children: [
          _StatChip(Icons.note_rounded, '${NoteData.notes.length}', 'Notes'),
          const SizedBox(width: 10),
          _StatChip(Icons.folder_rounded, '${NoteData.folders.length}', 'Folders'),
          const SizedBox(width: 10),
          _StatChip(Icons.push_pin_rounded, '${pinned.length}', 'Pinned'),
        ]),
        const SizedBox(height: 20),

        if (pinned.isNotEmpty) ...[
          const Text('Pinned', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          MasonryGridView.count(
            crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10,
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
            itemCount: pinned.length,
            itemBuilder: (_, i) => NoteCard(
              note: pinned[i],
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NoteDetailScreen(note: pinned[i]))),
            ),
          ),
          const SizedBox(height: 20),
        ],

        const Text('Recent', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
        const SizedBox(height: 10),
        MasonryGridView.count(
          crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10,
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          itemCount: recent.length,
          itemBuilder: (_, i) => NoteCard(
            note: recent[i],
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NoteDetailScreen(note: recent[i]))),
          ),
        ),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String value, label;
  const _StatChip(this.icon, this.value, this.label);

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(14), boxShadow: [AppTheme.cardShadow]),
      child: Column(children: [
        Icon(icon, color: AppTheme.secondary, size: 18),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.primary)),
        Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
      ]),
    ),
  );
}

import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../data/note_data.dart';
import '../theme/app_theme.dart';

class NoteDetailScreen extends StatelessWidget {
  final Note note;
  const NoteDetailScreen({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final folder = NoteData.getFolderById(note.folderId);
    return Scaffold(
      backgroundColor: note.backgroundColor,
      appBar: AppBar(
        backgroundColor: note.backgroundColor,
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        actions: [
          if (note.isPinned) const Icon(Icons.push_pin_rounded, color: AppTheme.secondary, size: 20),
          const SizedBox(width: 8),
          IconButton(icon: const Icon(Icons.edit_rounded), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert_rounded), onPressed: () {}),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        if (folder != null) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: folder.color.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(folder.icon, size: 14, color: folder.color),
              const SizedBox(width: 4),
              Text(folder.name, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: folder.color)),
            ]),
          ),
          const SizedBox(height: 16),
        ],
        Text(note.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.textPrimary, height: 1.3)),
        const SizedBox(height: 8),
        Row(children: [
          Text(note.formattedDate, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
          const SizedBox(width: 12),
          Text(note.readTime, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
          const SizedBox(width: 12),
          Text('${note.wordCount} words', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
        ]),
        const SizedBox(height: 20),
        const Divider(color: AppTheme.divider),
        const SizedBox(height: 16),
        Text(note.content, style: const TextStyle(fontSize: 15, color: AppTheme.textPrimary, height: 1.7)),
        if (note.tags.isNotEmpty) ...[
          const SizedBox(height: 24),
          Wrap(spacing: 8, runSpacing: 8, children: note.tags.map((t) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(20)),
            child: Text(t.name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.primary)),
          )).toList()),
        ],
        const SizedBox(height: 40),
      ]),
    );
  }
}

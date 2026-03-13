import 'package:flutter/material.dart';
import '../data/note_data.dart';
import '../theme/app_theme.dart';
import '../widgets/note_card.dart';
import 'note_detail_screen.dart';

class FoldersScreen extends StatelessWidget {
  const FoldersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(title: const Text('Folders')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        GridView.builder(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.4),
          itemCount: NoteData.folders.length,
          itemBuilder: (_, i) {
            final f = NoteData.folders[i];
            final count = NoteData.getNotesInFolder(f.id).length;
            return GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => _FolderDetailScreen(folderId: f.id, folderName: f.name))),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(16), boxShadow: [AppTheme.cardShadow]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(color: f.color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
                    child: Icon(f.icon, color: f.color, size: 20),
                  ),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(f.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                    Text('$count notes', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                  ]),
                ]),
              ),
            );
          },
        ),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class _FolderDetailScreen extends StatelessWidget {
  final String folderId;
  final String folderName;
  const _FolderDetailScreen({required this.folderId, required this.folderName});

  @override
  Widget build(BuildContext context) {
    final notes = NoteData.getNotesInFolder(folderId);
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(title: Text(folderName)),
      body: notes.isEmpty
        ? const Center(child: Text('No notes in this folder', style: TextStyle(color: AppTheme.textSecondary)))
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: notes.length,
            itemBuilder: (_, i) => ListNoteCard(
              note: notes[i],
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NoteDetailScreen(note: notes[i]))),
            ),
          ),
    );
  }
}

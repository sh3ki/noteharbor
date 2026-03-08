import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/note_model.dart';
import '../theme/app_theme.dart';
import '../widgets/note_card.dart';
import 'note_detail_screen.dart';

class FoldersScreen extends StatefulWidget {
  const FoldersScreen({super.key});

  @override
  State<FoldersScreen> createState() => _FoldersScreenState();
}

class _FoldersScreenState extends State<FoldersScreen> {
  String? _selectedFolderId;

  @override
  Widget build(BuildContext context) {
    final folders = MockData.folders;

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: const Text(
          'Folders',
          style: TextStyle(
            fontFamily: 'Lato',
            fontWeight: FontWeight.w900,
            fontSize: 22,
            color: AppTheme.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.create_new_folder_outlined,
                color: AppTheme.primary),
            onPressed: () => _showCreateFolderDialog(context),
          ),
        ],
      ),
      body: _selectedFolderId == null
          ? _buildFolderGrid(folders)
          : _buildFolderNotes(_selectedFolderId!),
    );
  }

  Widget _buildFolderGrid(List<NoteFolder> folders) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 12),
            child: Text(
              '${folders.length} folders',
              style: const TextStyle(
                fontFamily: 'Lato',
                fontSize: 13,
                color: AppTheme.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
              itemCount: folders.length,
              itemBuilder: (_, i) {
                final f = folders[i];
                final count = MockData.getNotesInFolder(f.id).length;
                return GestureDetector(
                  onTap: () => setState(() => _selectedFolderId = f.id),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          f.color.withOpacity(0.15),
                          f.color.withOpacity(0.05),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: f.color.withOpacity(0.2)),
                      boxShadow: [AppTheme.cardShadow],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: f.color.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(f.icon, color: f.color, size: 24),
                          ),
                          const Spacer(),
                          Text(
                            f.name,
                            style: TextStyle(
                              fontFamily: 'Lato',
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color: f.color,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '$count ${count == 1 ? 'note' : 'notes'}',
                            style: const TextStyle(
                              fontFamily: 'Lato',
                              fontSize: 12,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFolderNotes(String folderId) {
    final folder = MockData.getFolderById(folderId);
    final notes = MockData.getNotesInFolder(folderId);

    return Column(
      children: [
        // Back header
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                    size: 18, color: AppTheme.textPrimary),
                onPressed: () => setState(() => _selectedFolderId = null),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: folder!.color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(folder.icon, color: folder.color, size: 20),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    folder.name,
                    style: TextStyle(
                      fontFamily: 'Lato',
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: folder.color,
                    ),
                  ),
                  Text(
                    '${notes.length} notes',
                    style: const TextStyle(
                      fontFamily: 'Lato',
                      fontSize: 11,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: notes.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.note_outlined,
                          size: 48, color: AppTheme.textSecondary),
                      SizedBox(height: 8),
                      Text('No notes in this folder',
                          style: TextStyle(
                              fontFamily: 'Lato',
                              color: AppTheme.textSecondary)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: notes.length,
                  itemBuilder: (_, i) => ListNoteCard(
                    note: notes[i],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => NoteDetailScreen(note: notes[i]),
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  void _showCreateFolderDialog(BuildContext context) {
    final controller = TextEditingController();
    Color selectedColor = AppTheme.folderColors[0];
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          title: const Text('New Folder',
              style: TextStyle(
                  fontFamily: 'Lato', fontWeight: FontWeight.w700)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  hintText: 'Folder name',
                  prefixIcon: Icon(Icons.folder_outlined),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: AppTheme.folderColors
                    .map((c) => GestureDetector(
                          onTap: () =>
                              setDialogState(() => selectedColor = c),
                          child: Container(
                            width: 32,
                            height: 32,
                            margin: const EdgeInsets.only(right: 8),
                            decoration: BoxDecoration(
                              color: c,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: c == selectedColor
                                    ? AppTheme.textPrimary
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              style: ElevatedButton.styleFrom(
                  backgroundColor: selectedColor,
                  foregroundColor: Colors.white),
              child: const Text('Create',
                  style: TextStyle(fontFamily: 'Lato')),
            ),
          ],
        ),
      ),
    );
  }
}

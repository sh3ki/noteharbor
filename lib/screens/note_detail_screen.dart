import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import 'create_note_screen.dart';

class NoteDetailScreen extends StatelessWidget {
  final Note note;
  const NoteDetailScreen({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final folder = MockData.getFolderById(note.folderId);
    final folderColor = folder?.color ?? AppTheme.primary;

    return Scaffold(
      backgroundColor: note.backgroundColor,
      appBar: AppBar(
        backgroundColor: note.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppTheme.textPrimary, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (note.isPinned)
            const Icon(Icons.push_pin_rounded,
                color: AppTheme.primary, size: 20),
          IconButton(
            icon: const Icon(Icons.share_outlined,
                color: AppTheme.textSecondary, size: 20),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.edit_rounded,
                color: AppTheme.primary, size: 20),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CreateNoteScreen(note: note),
              ),
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded,
                color: AppTheme.textSecondary),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            onSelected: (_) {},
            itemBuilder: (_) => [
              const PopupMenuItem(
                  value: 'pin',
                  child: Row(children: [
                    Icon(Icons.push_pin_outlined),
                    SizedBox(width: 8),
                    Text('Pin note'),
                  ])),
              const PopupMenuItem(
                  value: 'archive',
                  child: Row(children: [
                    Icon(Icons.archive_outlined),
                    SizedBox(width: 8),
                    Text('Archive'),
                  ])),
              const PopupMenuItem(
                  value: 'delete',
                  child: Row(children: [
                    Icon(Icons.delete_outline, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Delete',
                        style: TextStyle(color: Colors.red)),
                  ])),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Folder badge
            if (folder != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: folderColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(folder.icon, size: 12, color: folderColor),
                    const SizedBox(width: 5),
                    Text(
                      folder.name,
                      style: TextStyle(
                        fontFamily: 'Lato',
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                        color: folderColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Title
            Text(
              note.title,
              style: const TextStyle(
                fontFamily: 'Lato',
                fontWeight: FontWeight.w900,
                fontSize: 26,
                color: AppTheme.textPrimary,
                height: 1.2,
              ),
            ),

            const SizedBox(height: 12),

            // Metadata row
            Row(
              children: [
                Icon(Icons.access_time_rounded,
                    size: 13, color: AppTheme.textSecondary),
                const SizedBox(width: 4),
                Text(
                  'Updated ${note.formattedDate}',
                  style: const TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(width: 12),
                Icon(Icons.text_fields_rounded,
                    size: 13, color: AppTheme.textSecondary),
                const SizedBox(width: 4),
                Text(
                  '${note.wordCount} words · ${note.readTime}',
                  style: const TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),

            // Tags
            if (note.tags.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: note.tags
                    .map((t) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '#${t.name}',
                            style: const TextStyle(
                              fontFamily: 'Lato',
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primary,
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ],

            const SizedBox(height: 20),

            // Divider
            Divider(color: folderColor.withOpacity(0.2), thickness: 1),

            const SizedBox(height: 16),

            // Content
            SelectableText(
              note.content,
              style: const TextStyle(
                fontFamily: 'Lato',
                fontSize: 16,
                color: AppTheme.textPrimary,
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _BottomAction(
                icon: Icons.push_pin_outlined,
                label: 'Pin',
                onTap: () {},
              ),
              _BottomAction(
                icon: Icons.drive_file_move_outlined,
                label: 'Move',
                onTap: () {},
              ),
              _BottomAction(
                icon: Icons.color_lens_outlined,
                label: 'Color',
                onTap: () => _showColorPicker(context),
              ),
              _BottomAction(
                icon: Icons.delete_outline_rounded,
                label: 'Delete',
                color: Colors.red,
                onTap: () => _showDeleteDialog(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showColorPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape:
          const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(
              top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Note Color',
                style: TextStyle(
                    fontFamily: 'Lato',
                    fontWeight: FontWeight.w700,
                    fontSize: 16)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: AppTheme.noteColors
                  .map((c) => GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: c,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: c == note.backgroundColor
                                  ? AppTheme.primary
                                  : AppTheme.divider,
                              width: 2,
                            ),
                          ),
                          child: c == note.backgroundColor
                              ? const Icon(Icons.check_rounded,
                                  size: 18, color: AppTheme.primary)
                              : null,
                        ),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Note',
            style: TextStyle(fontFamily: 'Lato', fontWeight: FontWeight.w700)),
        content: const Text(
            'This note will be moved to trash. You can restore it within 30 days.',
            style: TextStyle(fontFamily: 'Lato')),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Delete',
                  style: TextStyle(color: Colors.red))),
        ],
      ),
    );
  }
}

class _BottomAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  const _BottomAction(
      {required this.icon,
      required this.label,
      required this.onTap,
      this.color = AppTheme.textSecondary});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 2),
            Text(label,
                style: TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 11,
                    color: color,
                    fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

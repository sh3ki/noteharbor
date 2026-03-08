import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback? onTap;
  final bool compact;

  const NoteCard({
    super.key,
    required this.note,
    this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final folder = MockData.getFolderById(note.folderId);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: note.backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: note.backgroundColor == AppTheme.noteColors[0]
                ? AppTheme.divider
                : note.backgroundColor.withOpacity(0.5),
          ),
          boxShadow: [AppTheme.cardShadow],
        ),
        child: Padding(
          padding: EdgeInsets.all(compact ? 12 : 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: pin + folder tag
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (folder != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: folder.color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(folder.icon,
                              size: 10, color: folder.color),
                          const SizedBox(width: 3),
                          Text(
                            folder.name,
                            style: TextStyle(
                              fontFamily: 'Lato',
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: folder.color,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    const SizedBox.shrink(),
                  if (note.isPinned)
                    const Icon(Icons.push_pin_rounded,
                        size: 14, color: AppTheme.primary),
                ],
              ),

              const SizedBox(height: 8),

              // Title
              Text(
                note.title,
                maxLines: compact ? 1 : 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Lato',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                  height: 1.3,
                ),
              ),

              if (!compact) ...[
                const SizedBox(height: 6),
                Text(
                  note.preview,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],

              const SizedBox(height: 10),

              // Footer: date + word count
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    note.formattedDate,
                    style: const TextStyle(
                      fontFamily: 'Lato',
                      fontSize: 10,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  Text(
                    note.readTime,
                    style: const TextStyle(
                      fontFamily: 'Lato',
                      fontSize: 10,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ListNoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback? onTap;

  const ListNoteCard({super.key, required this.note, this.onTap});

  @override
  Widget build(BuildContext context) {
    final folder = MockData.getFolderById(note.folderId);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: note.backgroundColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.divider.withOpacity(0.8)),
          boxShadow: [AppTheme.cardShadow],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left color indicator
            Container(
              width: 4,
              height: 50,
              decoration: BoxDecoration(
                color: folder?.color ?? AppTheme.primary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          note.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Lato',
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          if (note.isPinned)
                            const Padding(
                              padding: EdgeInsets.only(right: 4),
                              child: Icon(Icons.push_pin_rounded,
                                  size: 12, color: AppTheme.primary),
                            ),
                          Text(
                            note.formattedDate,
                            style: const TextStyle(
                              fontFamily: 'Lato',
                              fontSize: 10,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    note.preview,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Lato',
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                      height: 1.4,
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

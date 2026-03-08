import 'package:flutter/material.dart';

enum NoteTag { work, personal, ideas, study, health, travel, finance, other }

class NoteFolder {
  final String id;
  final String name;
  final Color color;
  final IconData icon;

  const NoteFolder({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
  });
}

class Note {
  final String id;
  final String title;
  final String content;
  final Color backgroundColor;
  final String folderId;
  final List<NoteTag> tags;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPinned;
  final bool isArchived;

  const Note({
    required this.id,
    required this.title,
    required this.content,
    required this.backgroundColor,
    required this.folderId,
    required this.createdAt,
    required this.updatedAt,
    this.tags = const [],
    this.isPinned = false,
    this.isArchived = false,
  });

  String get preview {
    if (content.isEmpty) return 'No additional text';
    final text = content.replaceAll('\n', ' ').trim();
    return text.length > 120 ? '${text.substring(0, 120)}...' : text;
  }

  int get wordCount {
    if (content.trim().isEmpty) return 0;
    return content.trim().split(RegExp(r'\s+')).length;
  }

  String get readTime {
    final words = wordCount;
    final minutes = (words / 200).ceil();
    return minutes <= 1 ? '1 min read' : '$minutes min read';
  }

  String get formattedDate {
    final now = DateTime.now();
    final diff = now.difference(updatedAt);
    if (diff.inDays == 0) {
      if (diff.inHours == 0) return '${diff.inMinutes}m ago';
      return '${diff.inHours}h ago';
    }
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    final months = [
      'Jan','Feb','Mar','Apr','May','Jun',
      'Jul','Aug','Sep','Oct','Nov','Dec'
    ];
    return '${months[updatedAt.month - 1]} ${updatedAt.day}';
  }
}

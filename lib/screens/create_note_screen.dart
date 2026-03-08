import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

class CreateNoteScreen extends StatefulWidget {
  final Note? note;
  const CreateNoteScreen({super.key, this.note});

  @override
  State<CreateNoteScreen> createState() => _CreateNoteScreenState();
}

class _CreateNoteScreenState extends State<CreateNoteScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late Color _selectedColor;
  late String _selectedFolder;
  late List<NoteTag> _selectedTags;
  bool _isPinned = false;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.note?.title ?? '');
    _contentController =
        TextEditingController(text: widget.note?.content ?? '');
    _selectedColor = widget.note?.backgroundColor ?? AppTheme.noteColors[0];
    _selectedFolder = widget.note?.folderId ?? 'personal';
    _selectedTags = List.from(widget.note?.tags ?? []);
    _isPinned = widget.note?.isPinned ?? false;
    _titleController.addListener(() => setState(() => _hasChanges = true));
    _contentController.addListener(() => setState(() => _hasChanges = true));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.note != null;
    return Scaffold(
      backgroundColor: _selectedColor,
      appBar: AppBar(
        backgroundColor: _selectedColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppTheme.textPrimary, size: 18),
          onPressed: () => _handleBack(context),
        ),
        title: Text(
          isEditing ? 'Edit Note' : 'New Note',
          style: const TextStyle(
            fontFamily: 'Lato',
            fontWeight: FontWeight.w700,
            fontSize: 16,
            color: AppTheme.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isPinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
              color: _isPinned ? AppTheme.primary : AppTheme.textSecondary,
              size: 20,
            ),
            onPressed: () => setState(() {
              _isPinned = !_isPinned;
              _hasChanges = true;
            }),
          ),
          IconButton(
            icon: const Icon(Icons.color_lens_outlined,
                color: AppTheme.textSecondary, size: 20),
            onPressed: () => _showColorPicker(context),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ElevatedButton(
              onPressed: _hasChanges ? () => _saveNote(context) : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                disabledBackgroundColor: AppTheme.divider,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Save',
                  style: TextStyle(
                      fontFamily: 'Lato', fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Folder selector
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: SizedBox(
              height: 34,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: MockData.folders.length,
                itemBuilder: (_, i) {
                  final f = MockData.folders[i];
                  final isSelected = f.id == _selectedFolder;
                  return GestureDetector(
                    onTap: () => setState(() {
                      _selectedFolder = f.id;
                      _hasChanges = true;
                    }),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? f.color
                            : f.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(f.icon,
                              size: 12,
                              color: isSelected ? Colors.white : f.color),
                          const SizedBox(width: 4),
                          Text(
                            f.name,
                            style: TextStyle(
                              fontFamily: 'Lato',
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: isSelected ? Colors.white : f.color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Title
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
            child: TextField(
              controller: _titleController,
              style: const TextStyle(
                fontFamily: 'Lato',
                fontWeight: FontWeight.w900,
                fontSize: 22,
                color: AppTheme.textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'Title',
                hintStyle: TextStyle(
                  fontFamily: 'Lato',
                  fontWeight: FontWeight.w900,
                  fontSize: 22,
                  color: AppTheme.textSecondary,
                ),
                border: InputBorder.none,
                filled: false,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 8),
              ),
              maxLines: 2,
              minLines: 1,
              textInputAction: TextInputAction.next,
            ),
          ),

          // Tags
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                ...NoteTag.values.map((t) {
                  final isSelected = _selectedTags.contains(t);
                  return GestureDetector(
                    onTap: () => setState(() {
                      if (isSelected) {
                        _selectedTags.remove(t);
                      } else {
                        _selectedTags.add(t);
                      }
                      _hasChanges = true;
                    }),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppTheme.primary.withOpacity(0.15)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? AppTheme.primary
                              : AppTheme.divider,
                        ),
                      ),
                      child: Text(
                        '#${t.name}',
                        style: TextStyle(
                          fontFamily: 'Lato',
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? AppTheme.primary
                              : AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),

          Divider(height: 1, color: AppTheme.divider.withOpacity(0.6)),

          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: TextField(
                controller: _contentController,
                style: const TextStyle(
                  fontFamily: 'Lato',
                  fontSize: 15,
                  color: AppTheme.textPrimary,
                  height: 1.7,
                ),
                decoration: const InputDecoration(
                  hintText: 'Start writing your note...',
                  hintStyle: TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 15,
                    color: AppTheme.textSecondary,
                  ),
                  border: InputBorder.none,
                  filled: false,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
              ),
            ),
          ),
        ],
      ),
      // Word count footer
      bottomNavigationBar: SafeArea(
        child: Container(
          color: _selectedColor,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_contentController.text.trim().isEmpty ? 0 : _contentController.text.trim().split(RegExp(r'\s+')).length} words',
                style: const TextStyle(
                  fontFamily: 'Lato',
                  fontSize: 11,
                  color: AppTheme.textSecondary,
                ),
              ),
              Text(
                '${_contentController.text.length} characters',
                style: const TextStyle(
                  fontFamily: 'Lato',
                  fontSize: 11,
                  color: AppTheme.textSecondary,
                ),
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
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Note Background',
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
                        onTap: () {
                          setState(() {
                            _selectedColor = c;
                            _hasChanges = true;
                          });
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: c,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: c == _selectedColor
                                  ? AppTheme.primary
                                  : AppTheme.divider,
                              width: 2,
                            ),
                          ),
                          child: c == _selectedColor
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

  void _saveNote(BuildContext context) {
    if (_titleController.text.isEmpty &&
        _contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please add a title or content',
              style: TextStyle(fontFamily: 'Lato')),
          backgroundColor: AppTheme.primary,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    setState(() => _hasChanges = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            widget.note != null ? 'Note updated!' : 'Note saved!',
            style: const TextStyle(fontFamily: 'Lato')),
        backgroundColor: AppTheme.accent,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
    Navigator.pop(context);
  }

  void _handleBack(BuildContext context) {
    if (_hasChanges) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          title: const Text('Discard changes?',
              style: TextStyle(
                  fontFamily: 'Lato', fontWeight: FontWeight.w700)),
          content: const Text(
              'Your changes have not been saved.',
              style: TextStyle(fontFamily: 'Lato')),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Keep editing')),
            TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child:
                    const Text('Discard', style: TextStyle(color: Colors.red))),
          ],
        ),
      );
    } else {
      Navigator.pop(context);
    }
  }
}

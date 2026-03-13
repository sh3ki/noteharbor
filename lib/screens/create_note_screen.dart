import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CreateNoteScreen extends StatefulWidget {
  const CreateNoteScreen({super.key});
  @override
  State<CreateNoteScreen> createState() => _CreateNoteScreenState();
}

class _CreateNoteScreenState extends State<CreateNoteScreen> {
  final _titleCtrl = TextEditingController();
  final _contentCtrl = TextEditingController();
  Color _selectedColor = AppTheme.noteColors[0];

  @override
  void dispose() { _titleCtrl.dispose(); _contentCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _selectedColor,
      appBar: AppBar(
        backgroundColor: _selectedColor,
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: const Text('New Note', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
        actions: [
          TextButton(
            onPressed: () { Navigator.pop(context); },
            child: const Text('Save', style: TextStyle(fontWeight: FontWeight.w700, color: AppTheme.primary)),
          ),
        ],
      ),
      body: Column(children: [
        // Color picker
        SizedBox(
          height: 44,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: AppTheme.noteColors.length,
            itemBuilder: (_, i) => GestureDetector(
              onTap: () => setState(() => _selectedColor = AppTheme.noteColors[i]),
              child: Container(
                width: 32, height: 32,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: AppTheme.noteColors[i],
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _selectedColor == AppTheme.noteColors[i] ? AppTheme.primary : AppTheme.divider,
                    width: _selectedColor == AppTheme.noteColors[i] ? 2.5 : 1,
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(children: [
              TextField(
                controller: _titleCtrl,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                decoration: const InputDecoration(hintText: 'Title', border: InputBorder.none, fillColor: Colors.transparent, filled: true),
              ),
              Expanded(
                child: TextField(
                  controller: _contentCtrl,
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  style: const TextStyle(fontSize: 15, color: AppTheme.textPrimary, height: 1.7),
                  decoration: const InputDecoration(hintText: 'Start writing...', border: InputBorder.none, fillColor: Colors.transparent, filled: true),
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}

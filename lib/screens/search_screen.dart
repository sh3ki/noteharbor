import 'package:flutter/material.dart';
import '../data/note_data.dart';
import '../theme/app_theme.dart';
import '../widgets/note_card.dart';
import 'note_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl = TextEditingController();
  String _query = '';

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final results = _query.isEmpty ? <dynamic>[] : NoteData.searchNotes(_query);
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(title: const Text('Search')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TextField(
            controller: _ctrl,
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search notes...',
              prefixIcon: const Icon(Icons.search_rounded, color: AppTheme.textSecondary),
              suffixIcon: _query.isNotEmpty ? IconButton(icon: const Icon(Icons.close_rounded), onPressed: () { _ctrl.clear(); setState(() => _query = ''); }) : null,
            ),
          ),
        ),
        Expanded(
          child: _query.isEmpty
            ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.search_rounded, size: 48, color: AppTheme.textSecondary.withOpacity(0.4)),
                const SizedBox(height: 12),
                const Text('Search your notes', style: TextStyle(color: AppTheme.textSecondary)),
              ]))
            : results.isEmpty
              ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(Icons.search_off_rounded, size: 48, color: AppTheme.textSecondary.withOpacity(0.4)),
                  const SizedBox(height: 12),
                  Text('No results for "$_query"', style: const TextStyle(color: AppTheme.textSecondary)),
                ]))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: results.length,
                  itemBuilder: (_, i) => ListNoteCard(
                    note: results[i],
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NoteDetailScreen(note: results[i]))),
                  ),
                ),
        ),
      ]),
    );
  }
}

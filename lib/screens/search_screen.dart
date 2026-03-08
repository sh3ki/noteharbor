import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/note_model.dart';
import '../theme/app_theme.dart';
import '../widgets/note_card.dart';
import 'note_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  List<Note> _results = [];
  bool _hasSearched = false;
  String _activeQuery = '';

  final List<String> _recentSearches = [
    'project roadmap',
    'morning routine',
    'japan trip',
    'workout plan',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search(String query) {
    setState(() {
      _activeQuery = query;
      _hasSearched = query.isNotEmpty;
      _results = query.isEmpty ? [] : MockData.searchNotes(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: const Text(
          'Search',
          style: TextStyle(
            fontFamily: 'Lato',
            fontWeight: FontWeight.w900,
            fontSize: 22,
            color: AppTheme.textPrimary,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            Container(
              decoration: BoxDecoration(
                color: AppTheme.cardBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.divider),
                boxShadow: [AppTheme.cardShadow],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _search,
                style: const TextStyle(
                  fontFamily: 'Lato',
                  fontSize: 14,
                  color: AppTheme.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'Search notes, titles, content...',
                  hintStyle: const TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                  ),
                  prefixIcon: const Icon(Icons.search_rounded,
                      color: AppTheme.textSecondary, size: 22),
                  suffixIcon: _activeQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded,
                              color: AppTheme.textSecondary, size: 20),
                          onPressed: () {
                            _searchController.clear();
                            _search('');
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  filled: false,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Content
            if (!_hasSearched) ...[
              // Recent searches
              const Text(
                'Recent Searches',
                style: TextStyle(
                  fontFamily: 'Lato',
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 10),
              ..._recentSearches.map((s) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppTheme.divider,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.history_rounded,
                          size: 18, color: AppTheme.textSecondary),
                    ),
                    title: Text(s,
                        style: const TextStyle(
                          fontFamily: 'Lato',
                          fontSize: 14,
                          color: AppTheme.textPrimary,
                        )),
                    trailing: const Icon(Icons.north_west_rounded,
                        size: 16, color: AppTheme.textSecondary),
                    onTap: () {
                      _searchController.text = s;
                      _search(s);
                    },
                  )),

              const SizedBox(height: 20),

              // Browse by folder
              const Text(
                'Browse by Folder',
                style: TextStyle(
                  fontFamily: 'Lato',
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: MockData.folders
                    .map((f) => GestureDetector(
                          onTap: () {
                            _searchController.text = f.name;
                            _search(f.name);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: f.color.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(f.icon,
                                    size: 14, color: f.color),
                                const SizedBox(width: 5),
                                Text(
                                  f.name,
                                  style: TextStyle(
                                    fontFamily: 'Lato',
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                    color: f.color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ] else ...[
              // Search results header
              Row(
                children: [
                  Text(
                    '${_results.length} result${_results.length != 1 ? 's' : ''} ',
                    style: const TextStyle(
                      fontFamily: 'Lato',
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  Text(
                    'for "$_activeQuery"',
                    style: const TextStyle(
                      fontFamily: 'Lato',
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: _results.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search_off_rounded,
                                size: 56,
                                color: AppTheme.textSecondary
                                    .withOpacity(0.3)),
                            const SizedBox(height: 12),
                            const Text(
                              'No notes found',
                              style: TextStyle(
                                fontFamily: 'Lato',
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try searching for a different keyword',
                              style: TextStyle(
                                fontFamily: 'Lato',
                                fontSize: 13,
                                color: AppTheme.textSecondary
                                    .withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: _results.length,
                        itemBuilder: (_, i) => ListNoteCard(
                          note: _results[i],
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  NoteDetailScreen(note: _results[i]),
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

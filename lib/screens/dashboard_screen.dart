import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/note_model.dart';
import '../theme/app_theme.dart';
import '../widgets/note_card.dart';
import '../widgets/app_logo.dart';
import 'note_detail_screen.dart';
import 'create_note_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isGridView = true;
  String _selectedFilter = 'All';
  final List<String> _filters = [
    'All', 'Pinned', 'Work', 'Personal', 'Ideas', 'Study'
  ];

  List<Note> get _filteredNotes {
    final all = MockData.notes.where((n) => !n.isArchived).toList();
    switch (_selectedFilter) {
      case 'Pinned':
        return all.where((n) => n.isPinned).toList();
      case 'Work':
        return all.where((n) => n.folderId == 'work').toList();
      case 'Personal':
        return all.where((n) => n.folderId == 'personal').toList();
      case 'Ideas':
        return all.where((n) => n.folderId == 'ideas').toList();
      case 'Study':
        return all.where((n) => n.folderId == 'study').toList();
      default:
        return all;
    }
  }

  @override
  Widget build(BuildContext context) {
    final pinnedNotes = MockData.pinnedNotes;
    final notes = _filteredNotes;

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: CustomScrollView(
        slivers: [
          // App bar
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: AppTheme.surface,
            elevation: 0,
            title: const AppLogo(size: 36),
            actions: [
              IconButton(
                icon: Icon(
                  _isGridView
                      ? Icons.view_list_rounded
                      : Icons.grid_view_rounded,
                  color: AppTheme.textPrimary,
                ),
                onPressed: () => setState(() => _isGridView = !_isGridView),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: AppTheme.primary.withOpacity(0.15),
                  child: const Text(
                    'JR',
                    style: TextStyle(
                      fontFamily: 'Lato',
                      fontWeight: FontWeight.w900,
                      fontSize: 11,
                      color: AppTheme.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),

          // Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'My Notes',
                    style: TextStyle(
                      fontFamily: 'Lato',
                      fontWeight: FontWeight.w900,
                      fontSize: 28,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${MockData.notes.length} notes · ${pinnedNotes.length} pinned',
                    style: const TextStyle(
                      fontFamily: 'Lato',
                      fontSize: 13,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Pinned section
          if (pinnedNotes.isNotEmpty && _selectedFilter == 'All') ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Row(
                  children: [
                    const Icon(Icons.push_pin_rounded,
                        size: 14, color: AppTheme.primary),
                    const SizedBox(width: 4),
                    const Text('Pinned',
                        style: TextStyle(
                          fontFamily: 'Lato',
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: AppTheme.primary,
                        )),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 150,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: pinnedNotes.length,
                  itemBuilder: (_, i) => SizedBox(
                    width: 200,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: NoteCard(
                        note: pinnedNotes[i],
                        compact: true,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                NoteDetailScreen(note: pinnedNotes[i]),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],

          // Filter chips
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 0, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('All Notes',
                          style: TextStyle(
                            fontFamily: 'Lato',
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            color: AppTheme.textSecondary,
                          )),
                      Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: Text('${notes.length} notes',
                            style: const TextStyle(
                              fontFamily: 'Lato',
                              fontSize: 12,
                              color: AppTheme.textSecondary,
                            )),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 36,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _filters.length,
                      itemBuilder: (_, i) {
                        final isSelected = _filters[i] == _selectedFilter;
                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedFilter = _filters[i]),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: EdgeInsets.only(
                                right: 8, left: i == 0 ? 0 : 0),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.primary
                                  : AppTheme.divider,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              _filters[i],
                              style: TextStyle(
                                fontFamily: 'Lato',
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                                color: isSelected
                                    ? Colors.white
                                    : AppTheme.textSecondary,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Notes grid or list
          if (_isGridView)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.78,
                ),
                delegate: SliverChildBuilderDelegate(
                  (_, i) => NoteCard(
                    note: notes[i],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => NoteDetailScreen(note: notes[i]),
                      ),
                    ),
                  ),
                  childCount: notes.length,
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => ListNoteCard(
                    note: notes[i],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => NoteDetailScreen(note: notes[i]),
                      ),
                    ),
                  ),
                  childCount: notes.length,
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CreateNoteScreen()),
        ),
        backgroundColor: AppTheme.primary,
        elevation: 6,
        child: const Icon(Icons.edit_rounded, color: Colors.white, size: 24),
      ),
    );
  }
}

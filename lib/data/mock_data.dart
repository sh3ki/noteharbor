import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../theme/app_theme.dart';

class MockData {
  static final List<NoteFolder> folders = [
    const NoteFolder(
        id: 'work',
        name: 'Work',
        color: Color(0xFF3B82F6),
        icon: Icons.work_outline_rounded),
    const NoteFolder(
        id: 'personal',
        name: 'Personal',
        color: Color(0xFFF59E0B),
        icon: Icons.person_outline_rounded),
    const NoteFolder(
        id: 'ideas',
        name: 'Ideas',
        color: Color(0xFF8B5CF6),
        icon: Icons.lightbulb_outline_rounded),
    const NoteFolder(
        id: 'study',
        name: 'Study',
        color: Color(0xFF10B981),
        icon: Icons.school_outlined),
    const NoteFolder(
        id: 'health',
        name: 'Health',
        color: Color(0xFFEF4444),
        icon: Icons.favorite_outline_rounded),
    const NoteFolder(
        id: 'travel',
        name: 'Travel',
        color: Color(0xFF06B6D4),
        icon: Icons.flight_outlined),
  ];

  static final List<Note> notes = [
    Note(
      id: '1',
      title: 'Project Roadmap Q1',
      content:
          'Key milestones for this quarter:\n\n1. Launch new onboarding flow by Jan 15\n2. API integration with Stripe — payment module\n3. Performance optimization: target < 2s load time\n4. User testing sessions: recruit 20 participants\n5. Marketing landing page redesign\n\nResources needed:\n- 2 backend devs\n- 1 UI designer\n- Budget: \$45,000',
      backgroundColor: Color(0xFFDBEAFE),
      folderId: 'work',
      tags: [NoteTag.work],
      createdAt: DateTime(2025, 1, 5),
      updatedAt: DateTime(2025, 1, 15, 9, 30),
      isPinned: true,
    ),
    Note(
      id: '2',
      title: 'Morning Routine Ideas',
      content:
          'Perfect morning – 5AM wake up schedule:\n\n5:00 – Wake up, no phone\n5:10 – Drink 500ml water + lemon\n5:20 – Exercise (30 mins)\n5:50 – Cold shower (2 mins)\n6:00 – Journaling (10 mins)\n6:10 – Read (20 mins)\n6:30 – Healthy breakfast\n7:00 – Deep work session starts\n\nKey rule: No social media before 10AM',
      backgroundColor: Color(0xFFDCFCE7),
      folderId: 'personal',
      tags: [NoteTag.personal, NoteTag.health],
      createdAt: DateTime(2025, 1, 3),
      updatedAt: DateTime(2025, 1, 14, 7, 15),
      isPinned: true,
    ),
    Note(
      id: '3',
      title: 'App Idea: MealPlan AI',
      content:
          'An AI-powered meal planning app that:\n- Learns your dietary preferences\n- Generates weekly meal plans\n- Auto-creates shopping lists\n- Integrates with grocery delivery\n\nMonetization: \$9.99/month subscription\nTarget: busy professionals, fitness enthusiasts\n\nTech stack: Flutter + Firebase + OpenAI API\nMVP timeline: 3 months',
      backgroundColor: Color(0xFFF3E8FF),
      folderId: 'ideas',
      tags: [NoteTag.ideas],
      createdAt: DateTime(2025, 1, 10),
      updatedAt: DateTime(2025, 1, 13, 22, 45),
    ),
    Note(
      id: '4',
      title: 'Flutter State Management',
      content:
          'Study notes — Riverpod vs Bloc\n\nRiverpod pros:\n• Simple syntax\n• No BuildContext needed\n• Easy testing\n• Code generation support\n\nBloc pros:\n• Strict separation\n• Great for complex state\n• Well-documented\n\nConclusion: Use Riverpod for mid-size apps, Bloc for enterprise.\n\nResources:\n- riverpod.dev documentation\n- YouTube: Reso Coder channel',
      backgroundColor: Color(0xFFFEF3C7),
      folderId: 'study',
      tags: [NoteTag.study],
      createdAt: DateTime(2025, 1, 8),
      updatedAt: DateTime(2025, 1, 12, 14, 0),
    ),
    Note(
      id: '5',
      title: 'Grocery List',
      content:
          'Weekly groceries:\n\n□ Greek yogurt (2 packs)\n□ Eggs (18)\n□ Avocados (4)\n□ Spinach (bag)\n□ Chicken breast (1kg)\n□ Salmon fillets (2)\n□ Oats (large)\n□ Almonds (bag)\n□ Blueberries (frozen)\n□ Sweet potatoes (3)\n□ Olive oil\n□ Lemons (6)\n□ Bananas (bunch)',
      backgroundColor: AppTheme.noteColors[0],
      folderId: 'personal',
      tags: [NoteTag.personal, NoteTag.health],
      createdAt: DateTime(2025, 1, 11),
      updatedAt: DateTime(2025, 1, 11, 18, 30),
    ),
    Note(
      id: '6',
      title: 'Meeting Notes — Design Sprint',
      content:
          'Participants: Sarah, Mike, Jordan, Liu\nDate: Jan 10, 2025\n\nAgenda:\n• Review current UX pain points\n• Map user journey\n• Sketch solutions (10 mins)\n• Vote on best ideas\n\nDecisions made:\n1. Redesign checkout flow (3 steps → 1 step)\n2. Add progress indicator to onboarding\n3. A/B test new home screen layout\n\nNext meeting: Jan 17 — prototype review',
      backgroundColor: Color(0xFFE0F2FE),
      folderId: 'work',
      tags: [NoteTag.work],
      createdAt: DateTime(2025, 1, 10),
      updatedAt: DateTime(2025, 1, 10, 11, 0),
    ),
    Note(
      id: '7',
      title: 'Japan Trip Planning 🇯🇵',
      content:
          'Tokyo itinerary — 10 days\n\nDay 1-2: Shibuya & Harajuku\nDay 3: Asakusa temple, Akihabara\nDay 4: Day trip to Nikko\nDay 5-6: Kyoto — Fushimi Inari, Arashiyama\nDay 7: Nara deer park\nDay 8: Osaka food tour\nDay 9-10: Hakone + Mount Fuji\n\nBudget: ¥350,000 (~\$2,300)\nBest time: April (cherry blossoms)\n\nMust eat: Ramen, Sushi, Okonomiyaki, Takoyaki',
      backgroundColor: Color(0xFFFFEDD5),
      folderId: 'travel',
      tags: [NoteTag.travel],
      createdAt: DateTime(2025, 1, 6),
      updatedAt: DateTime(2025, 1, 9, 20, 0),
    ),
    Note(
      id: '8',
      title: 'Investment Portfolio Notes',
      content:
          'Current allocation:\n• Index funds (VTSAX): 60%\n• Tech ETF (QQQ): 20%\n• International (VXUS): 10%\n• Bonds (BND): 5%\n• Cash: 5%\n\nGoals for 2025:\n- Increase monthly contribution to \$1,500\n- Max out Roth IRA (\$7,000)\n- Emergency fund: 6 months expenses\n\nDon\'t time the market. Stay consistent.',
      backgroundColor: Color(0xFFFCE7F3),
      folderId: 'personal',
      tags: [NoteTag.finance, NoteTag.personal],
      createdAt: DateTime(2025, 1, 1),
      updatedAt: DateTime(2025, 1, 8, 10, 0),
    ),
    Note(
      id: '9',
      title: 'Book Summary: Atomic Habits',
      content:
          'Key takeaways:\n\n1. 1% better every day = 37x better in a year\n2. Focus on systems, not goals\n3. Identity-based habits: "I am a writer"\n4. The 4 laws: Obvious, Attractive, Easy, Satisfying\n5. Habit stacking: "After [current], I will [new]"\n6. Two-minute rule: Start with 2-minute version\n7. Environment design > willpower\n\nFavorite quote: "You do not rise to the level of your goals. You fall to the level of your systems."',
      backgroundColor: Color(0xFFDCFCE7),
      folderId: 'study',
      tags: [NoteTag.study, NoteTag.personal],
      createdAt: DateTime(2025, 1, 4),
      updatedAt: DateTime(2025, 1, 7, 21, 0),
    ),
    Note(
      id: '10',
      title: 'Workout Plan — Week 2',
      content:
          'Push/Pull/Legs split:\n\nMonday (Push):\n• Bench Press: 4x8\n• Overhead Press: 3x10\n• Lateral Raises: 3x15\n• Tricep Pushdown: 3x12\n\nWednesday (Pull):\n• Deadlifts: 4x5\n• Pull-ups: 4xMax\n• Cable Rows: 3x12\n• Bicep Curls: 3x15\n\nFriday (Legs):\n• Squats: 4x8\n• Leg Press: 3x12\n• Hamstring Curls: 3x15\n• Calf Raises: 4x20',
      backgroundColor: Color(0xFFFEF3C7),
      folderId: 'health',
      tags: [NoteTag.health],
      createdAt: DateTime(2025, 1, 6),
      updatedAt: DateTime(2025, 1, 6, 8, 0),
    ),
    Note(
      id: '11',
      title: 'SaaS Idea: DevMetrics',
      content:
          'A developer productivity dashboard:\n\n- GitHub/GitLab integration\n- Code review time tracking\n- Team velocity metrics\n- Deploy frequency\n- Bug resolution time\n\nPricing: \$29/seat/month\nTarget: Dev teams 10-100 people\n\nCompetitors: LinearB, Swarmia\nDifferentiator: Beautiful UI + AI insights',
      backgroundColor: Color(0xFFF3E8FF),
      folderId: 'ideas',
      tags: [NoteTag.ideas, NoteTag.work],
      createdAt: DateTime(2025, 1, 9),
      updatedAt: DateTime(2025, 1, 9, 16, 0),
    ),
    Note(
      id: '12',
      title: 'French Vocabulary',
      content:
          'Week 3 words:\n\nBonjour — Hello\nMerci — Thank you\nS\'il vous plaît — Please\nExcusez-moi — Excuse me\nOù est... — Where is...\nCombien — How much\nJe voudrais — I would like\nL\'addition — The bill\nUn café — A coffee\nTrès bien — Very good\nJe ne comprends pas — I don\'t understand\nPouvez-vous parler lentement — Can you speak slowly',
      backgroundColor: Color(0xFFDBEAFE),
      folderId: 'study',
      tags: [NoteTag.study],
      createdAt: DateTime(2025, 1, 2),
      updatedAt: DateTime(2025, 1, 2, 19, 0),
    ),
  ];

  static List<Note> getNotesInFolder(String folderId) =>
      notes.where((n) => n.folderId == folderId && !n.isArchived).toList();

  static List<Note> get pinnedNotes =>
      notes.where((n) => n.isPinned && !n.isArchived).toList();

  static List<Note> searchNotes(String query) {
    final q = query.toLowerCase();
    return notes
        .where((n) =>
            !n.isArchived &&
            (n.title.toLowerCase().contains(q) ||
                n.content.toLowerCase().contains(q)))
        .toList();
  }

  static NoteFolder? getFolderById(String id) {
    try {
      return folders.firstWhere((f) => f.id == id);
    } catch (_) {
      return null;
    }
  }
}

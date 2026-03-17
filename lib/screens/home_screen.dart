import 'package:flutter/material.dart';
import '../services/history_service.dart';
import '../services/notification_service.dart';
import '../models/solution.dart';
import '../services/auth_service.dart';
import 'scanner_screen.dart';
import 'tutor_screen.dart';
import 'practice_screen.dart';
import 'formula_screen.dart';
import 'graph_screen.dart';
import 'solution_screen.dart';
import 'support_screen.dart';
import 'python_solver_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<MathSolution> _history = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  void _loadHistory() {
    setState(() {
      _history = HistoryService.getHistory();
    });
    // Demo notification
    if (_history.isEmpty) {
      NotificationService.showNotification(
        title: 'Welcome to Critics Math!',
        body: 'Scan your first math problem to see the magic!',
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   _buildActionGrid(),
                  const SizedBox(height: 30),
                  const Text(
                    'Recent History',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
          _buildHistoryList(),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 200.0,
      pinned: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.logout_rounded, color: Colors.white70),
          onPressed: () => _showLogoutDialog(context),
          tooltip: 'Sign Out',
        ),
        IconButton(
          icon: const Icon(Icons.help_outline_rounded, color: Colors.white),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SupportScreen())),
        ),
        const SizedBox(width: 8),
      ],
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
        title: const Text(
          'Critics Math',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1E2A78), Color(0xFF4DA6FF)],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -50,
                top: -50,
                child: Opacity(
                  opacity: 0.1,
                  child: Icon(Icons.calculate, size: 250, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.3,
      children: [
        _buildActionCard(
          'Scan Math',
          Icons.camera_alt_rounded,
          const Color(0xFF4DA6FF),
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScannerScreen())),
        ),
        _buildActionCard(
          'AI Tutor',
          Icons.psychology_rounded,
          const Color(0xFF8B5CF6),
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TutorScreen())),
        ),
        _buildActionCard(
          'Practice',
          Icons.quiz_rounded,
          const Color(0xFF10B981),
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PracticeScreen())),
        ),
        _buildActionCard(
          'Formulas',
          Icons.menu_book_rounded,
          const Color(0xFFF59E0B),
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FormulaScreen())),
        ),
        _buildActionCard(
          'Grapher',
          Icons.show_chart_rounded,
          const Color(0xFFEC4899),
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GraphScreen())),
        ),
        _buildActionCard(
          'Python Solver',
          Icons.code_rounded,
          const Color(0xFFFACC15),
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PythonSolverScreen())),
          subtitle: 'Specialized',
        ),
      ],
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              AuthService().signOut();
            },
            child: const Text('Sign Out', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(String title, IconData icon, Color color, VoidCallback onTap, {String? subtitle}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 40),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: color.withValues(alpha: 0.8),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryList() {
    if (_history.isEmpty) {
      return const SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 50.0),
            child: Text('No history yet. Start scanning!'),
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final solution = _history[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Card(
              color: const Color(0xFF1E293B),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                title: Text(
                  solution.equation,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Text(
                  'Answer: ${solution.answer}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.white70),
                ),
                trailing: IconButton(
                  icon: Icon(
                    solution.isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
                    color: solution.isFavorite ? const Color(0xFFFFD700) : Colors.white.withValues(alpha: 0.54),
                  ),
                  onPressed: () async {
                    await HistoryService.toggleFavorite(solution.equation, !solution.isFavorite);
                    _loadHistory();
                  },
                ),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => SolutionScreen(solution: solution)));
                },
              ),
            ),
          );
        },
        childCount: _history.length,
      ),
    );
  }
}

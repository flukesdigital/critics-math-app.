
import 'package:flutter/material.dart';

class FormulaScreen extends StatefulWidget {
  const FormulaScreen({super.key});

  @override
  State<FormulaScreen> createState() => _FormulaScreenState();
}

class _FormulaScreenState extends State<FormulaScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _filteredFormulas = [];

  final List<Map<String, dynamic>> _categories = [
    {
      'title': 'Algebra',
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF4DA6FF),
      'formulas': [
        {'name': 'Quadratic Formula', 'formula': 'x = [-b ± √(b² - 4ac)] / 2a'},
        {'name': 'Difference of Squares', 'formula': 'a² - b² = (a - b)(a + b)'},
        {'name': 'Binomial Theorem', 'formula': '(a + b)ⁿ = ∑ (nCr) aⁿ⁻ʳ bʳ'},
        {'name': 'Logarithm Rule', 'formula': 'logₐ(xy) = logₐx + logₐy'},
      ]
    },
    {
      'title': 'Geometry',
      'icon': Icons.change_history_rounded,
      'color': Color(0xFF10B981),
      'formulas': [
        {'name': 'Area of Circle', 'formula': 'A = πr²'},
        {'name': 'Pythagorean Theorem', 'formula': 'a² + b² = c²'},
        {'name': 'Volume of Sphere', 'formula': 'V = 4/3 πr³'},
        {'name': 'Volume of Cylinder', 'formula': 'V = πr²h'},
      ]
    },
    {
      'title': 'Calculus',
      'icon': Icons.functions_rounded,
      'color': Color(0xFF8B5CF6),
      'formulas': [
        {'name': 'Power Rule', 'formula': 'd/dx(xⁿ) = nxⁿ⁻¹'},
        {'name': 'Product Rule', 'formula': 'd/dx(uv) = u\'v + uv\''},
        {'name': 'Integration by Parts', 'formula': '∫u dv = uv - ∫v du'},
        {'name': 'Fundamental Theorem', 'formula': '∫ₐᵇ f(x) dx = F(b) - F(a)'},
      ]
    },
    {
      'title': 'Trigonometry',
      'icon': Icons.architecture_rounded,
      'color': Color(0xFFF59E0B),
      'formulas': [
        {'name': 'Pythagorean Identity', 'formula': 'sin²θ + cos²θ = 1'},
        {'name': 'Double Angle (sin)', 'formula': 'sin(2θ) = 2sinθcosθ'},
        {'name': 'Double Angle (cos)', 'formula': 'cos(2θ) = cos²θ - sin²θ'},
        {'name': 'Law of Sines', 'formula': 'a/sinA = b/sinB = c/sinC'},
      ]
    },
  ];

  @override
  void initState() {
    super.initState();
    _filteredFormulas = _categories;
  }

  void _filterSearch(String query) {
    if (query.isEmpty) {
      setState(() => _filteredFormulas = _categories);
      return;
    }

    final sanitizedQuery = query.toLowerCase();
    final results = _categories.map((cat) {
      final filteredList = (cat['formulas'] as List<Map<String, String>>)
          .where((f) => f['name']!.toLowerCase().contains(sanitizedQuery))
          .toList();
      
      if (filteredList.isNotEmpty) {
        return {
          ...cat,
          'formulas': filteredList,
        };
      }
      return null;
    }).whereType<Map<String, dynamic>>().toList();

    setState(() => _filteredFormulas = results);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formula Library'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: _filterSearch,
              decoration: InputDecoration(
                hintText: 'Search formulas...',
                prefixIcon: const Icon(Icons.search_rounded, color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: _filteredFormulas.isEmpty
                ? const Center(child: Text('No formulas found'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredFormulas.length,
                    itemBuilder: (context, index) {
                      final cat = _filteredFormulas[index];
                      return _buildCategorySection(cat);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySection(Map<String, dynamic> cat) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Row(
            children: [
              Icon(cat['icon'], color: cat['color'], size: 28),
              const SizedBox(width: 10),
              Text(
                cat['title'],
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
        ... (cat['formulas'] as List).map((f) => _buildFormulaCard(f, cat['color'])),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildFormulaCard(Map<String, dynamic> formula, Color color) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            formula['name'],
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            formula['formula'],
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: 'Courier', // Monospace for math
            ),
          ),
        ],
      ),
    );
  }
}

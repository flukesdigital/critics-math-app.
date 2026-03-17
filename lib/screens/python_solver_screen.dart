import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/solution.dart';
import 'solution_screen.dart';

class PythonSolverScreen extends StatefulWidget {
  const PythonSolverScreen({super.key});

  @override
  State<PythonSolverScreen> createState() => _PythonSolverScreenState();
}

class _PythonSolverScreenState extends State<PythonSolverScreen> {
  final _controller = TextEditingController();
  final _apiService = ApiService();
  String _selectedType = 'algebra';
  bool _isLoading = false;

  final List<String> _types = ['algebra', 'derivative', 'integral'];

  Future<void> _solve() async {
    if (_controller.text.isEmpty) return;

    setState(() => _isLoading = true);
    try {
      MathSolution solution = await _apiService.solveProblem(
        _controller.text.trim(),
        _selectedType,
      );
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SolutionScreen(solution: solution),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.redAccent),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Python Solver')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            DropdownButton<String>(
              value: _selectedType,
              isExpanded: true,
              dropdownColor: const Color(0xFF1E293B),
              items: _types.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value.toUpperCase()),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() => _selectedType = newValue!);
              },
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Enter math expression',
                hintText: 'e.g., x**2 - 4 or sin(x)',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _solve,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: _isLoading 
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Solve with Python', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

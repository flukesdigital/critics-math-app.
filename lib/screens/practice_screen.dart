
import 'package:flutter/material.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  final List<Map<String, dynamic>> _quizzes = [
    {
      'question': 'Solve for x: 2x + 5 = 15',
      'options': ['x = 4', 'x = 5', 'x = 6', 'x = 10'],
      'answer': 1, // index of 'x = 5'
    },
    {
      'question': 'What is the derivative of x^2?',
      'options': ['x', '2x', 'x^2', '2'],
      'answer': 1,
    },
    {
      'question': 'Value of sin(90°)?',
      'options': ['0', '0.5', '1', 'Undefined'],
      'answer': 2,
    },
  ];

  int _currentIndex = 0;
  int? _selectedOption;
  bool _showResult = false;
  int _score = 0;

  void _submitAnswer() {
    if (_selectedOption == null) return;
    
    setState(() {
      if (_selectedOption == _quizzes[_currentIndex]['answer']) {
        _score++;
      }
      _showResult = true;
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentIndex < _quizzes.length - 1) {
        _currentIndex++;
        _selectedOption = null;
        _showResult = false;
      } else {
        _showSummary();
      }
    });
  }

  void _showSummary() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Completed!'),
        content: Text('Your score: $_score / ${_quizzes.length}'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Pop dialog
              Navigator.pop(context); // Pop screen
            },
            child: const Text('Finish'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final quiz = _quizzes[_currentIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Practice Mode')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: (_currentIndex + 1) / _quizzes.length,
              backgroundColor: Colors.white10,
              valueColor: const AlwaysStoppedAnimation(Color(0xFF10B981)),
            ),
            const SizedBox(height: 30),
            Text(
              'Question ${_currentIndex + 1} of ${_quizzes.length}',
              style: const TextStyle(color: Colors.white54),
            ),
            const SizedBox(height: 10),
            Text(
              quiz['question'],
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ...List.generate(quiz['options'].length, (index) {
              return _buildOptionTile(index, quiz['options'][index]);
            }),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _showResult ? _nextQuestion : _submitAnswer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: Text(
                  _showResult ? 'Next Question' : 'Submit Answer',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile(int index, String text) {
    bool isSelected = _selectedOption == index;
    bool isCorrect = index == _quizzes[_currentIndex]['answer'];
    
    Color borderColor = Colors.white10;
    Color bgColor = const Color(0xFF1E293B);

    if (_showResult) {
      if (isCorrect) {
        borderColor = const Color(0xFF10B981);
        bgColor = const Color(0xFF10B981).withValues(alpha: 0.1);
      } else if (isSelected) {
        borderColor = Colors.redAccent;
        bgColor = Colors.redAccent.withValues(alpha: 0.1);
      }
    } else if (isSelected) {
      borderColor = const Color(0xFF10B981);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        onTap: _showResult ? null : () => setState(() => _selectedOption = index),
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: borderColor, width: 2),
          ),
          child: Row(
            children: [
              Text(
                '${String.fromCharCode(65 + index)}.',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(width: 15),
              Text(text, style: const TextStyle(fontSize: 18)),
              const Spacer(),
              if (_showResult && isCorrect)
                const Icon(Icons.check_circle, color: Color(0xFF10B981)),
              if (_showResult && isSelected && !isCorrect)
                const Icon(Icons.cancel, color: Colors.redAccent),
            ],
          ),
        ),
      ),
    );
  }
}

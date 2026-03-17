
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:math_expressions/math_expressions.dart';

class GraphScreen extends StatefulWidget {
  const GraphScreen({super.key});

  @override
  State<GraphScreen> createState() => _GraphScreenState();
}

class _GraphScreenState extends State<GraphScreen> {
  final TextEditingController _controller = TextEditingController();
  List<FlSpot> _spots = [];
  String? _errorMessage;

  void _generateGraph() {
    final text = _controller.text.trim().toLowerCase();
    if (text.isEmpty) return;

    setState(() {
      _spots = [];
      _errorMessage = null;
    });

    try {
      final Parser p = Parser();
      final Expression exp = p.parse(text);
      final ContextModel cm = ContextModel();

      final List<FlSpot> newSpots = [];
      for (double x = -10; x <= 10; x += 0.2) {
        cm.bindVariable(Variable('x'), Number(x));
        final double y = exp.evaluate(EvaluationType.REAL, cm);
        
        // Filter out invalid numbers (NaN or Infinity) to prevent chart crashes
        if (y.isFinite) {
          newSpots.add(FlSpot(x, y));
        }
      }

      setState(() {
        _spots = newSpots;
        if (_spots.isEmpty) {
          _errorMessage = "The function resulted in no visible points.";
        }
      });
    } catch (e) {
      setState(() {
        _errorMessage = "Invalid function error. Try something like 'x^2' or 'sin(x)'";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Function Grapher')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Enter function (e.g., x^2)',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.show_chart_rounded),
                  onPressed: _generateGraph,
                ),
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
              onSubmitted: (_) => _generateGraph(),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: _errorMessage != null
                  ? Center(child: Text(_errorMessage!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.redAccent)))
                  : LineChart(
                      LineChartData(
                        gridData: FlGridData(show: true, drawVerticalLine: true),
                        titlesData: FlTitlesData(
                          show: true,
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        ),
                        borderData: FlBorderData(show: true),
                        lineBarsData: [
                          LineChartBarData(
                            spots: _spots.isEmpty ? [const FlSpot(0, 0)] : _spots,
                            isCurved: true,
                            color: const Color(0xFF4DA6FF),
                            barWidth: 4,
                            dotData: FlDotData(show: false),
                            belowBarData: BarAreaData(show: true, color: const Color(0xFF4DA6FF).withValues(alpha: 0.1)),
                          ),
                        ],
                      ),
                    ),
              ),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                   _buildExampleChip('x^2'),
                   _buildExampleChip('sin(x)'),
                   _buildExampleChip('cos(x) * 2'),
                   _buildExampleChip('x^3 - 4*x'),
                   _buildExampleChip('sqrt(x)'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleChip(String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(
        label: Text(label),
        onPressed: () {
          _controller.text = label;
          _generateGraph();
        },
        backgroundColor: const Color(0xFF1E293B),
        labelStyle: const TextStyle(color: Color(0xFF4DA6FF)),
      ),
    );
  }
}

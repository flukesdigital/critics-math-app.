
class SolutionStep {
  final String title;
  final String content;

  SolutionStep({required this.title, required this.content});

  factory SolutionStep.fromJson(Map<String, dynamic> json) {
    return SolutionStep(
      title: json['title'] ?? '',
      content: json['content'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'content': content,
    };
  }
}

class MathSolution {
  final String equation;
  final String answer;
  final List<SolutionStep> steps;
  final String explanation;
  bool isFavorite;

  MathSolution({
    required this.equation,
    required this.answer,
    required this.steps,
    required this.explanation,
    this.isFavorite = false,
  });

  factory MathSolution.fromJson(Map<String, dynamic> json) {
    return MathSolution(
      equation: json['equation'] ?? '',
      answer: json['answer'] ?? '',
      steps: (json['steps'] as List?)
              ?.map((e) => SolutionStep.fromJson(e))
              .toList() ??
          [],
      explanation: json['explanation'] ?? '',
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'equation': equation,
      'answer': answer,
      'steps': steps.map((e) => e.toJson()).toList(),
      'explanation': explanation,
      'isFavorite': isFavorite,
    };
  }
}

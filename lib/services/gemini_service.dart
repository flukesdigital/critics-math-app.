
import 'dart:convert';
import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/solution.dart';

class GeminiService {
  // Demo Key
  static const String _apiKey = 'AIzaSyAr3bKhcegfVG2TSDYca22wRFJo7MXpcU8'; 
  
  final GenerativeModel _model;
  final GenerativeModel _visionModel;

  GeminiService()
      : _model = GenerativeModel(
          model: 'gemini-2.5-flash', 
          apiKey: _apiKey,
        ),
        _visionModel = GenerativeModel(
          model: 'gemini-2.5-flash', 
          apiKey: _apiKey
        );

  Future<MathSolution> solveMathProblem(String prompt) async {
    try {
      final response = await _model.generateContent([
        Content.text('''
          You are a math expert. Solve the following math problem and provide the response in valid JSON format.
          JSON structure:
          {
            "equation": "the original equation",
            "answer": "the final answer",
            "steps": [
              {"title": "Step 1", "content": "description of step 1"},
              ...
            ],
            "explanation": "a brief explanation of the concepts used"
          }
          
          Problem: $prompt
        ''')
      ]);

      final text = response.text;
      if (text == null) throw Exception('No response from AI');

      final jsonStart = text.indexOf('{');
      final jsonEnd = text.lastIndexOf('}') + 1;
      final jsonStr = text.substring(jsonStart, jsonEnd);
      
      return MathSolution.fromJson(json.decode(jsonStr));
    } catch (e) {
      return _generateDemoSolution(prompt, e.toString());
    }
  }

  Future<MathSolution> solveFromImage(File image) async {
    try {
      final imageBytes = await image.readAsBytes();
      final content = [
        Content.multi([
          TextPart('''
            Extract the math problem from this image and solve it. 
            Provide the response in valid JSON format.
            JSON structure:
            {
              "equation": "the extracted equation",
              "answer": "the final answer",
              "steps": [
                {"title": "Step 1", "content": "description of step 1"},
                ...
              ],
              "explanation": "a brief explanation of the concepts used"
            }
          '''),
          DataPart('image/jpeg', imageBytes),
        ])
      ];

      final response = await _visionModel.generateContent(content);
      final text = response.text;
      if (text == null) throw Exception('No response from AI');

      final jsonStart = text.indexOf('{');
      final jsonEnd = text.lastIndexOf('}') + 1;
      final jsonStr = text.substring(jsonStart, jsonEnd);
      
      return MathSolution.fromJson(json.decode(jsonStr));
    } catch (e) {
       return _generateDemoSolution("Image Content", e.toString());
    }
  }

  Future<String> getAiTutorResponse(String message, List<Content> history) async {
    try {
      final response = await _model.generateContent([Content.text(message)]);
      return response.text ?? 'I am sorry, I could not understand that.';
    } catch (e) {
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('v1beta') || errorStr.contains('not found')) {
        return "⚠️ CONFIGURATION ERROR: It looks like the app needs a restart. Please stop and run the app again.";
      }
      if (errorStr.contains('quota') || errorStr.contains('429')) {
        return "🕒 QUOTA EXCEEDED: You've hit the Gemini Free Tier limit (15 requests/min). Please wait 60 seconds or upgrade your API key in Google AI Studio.";
      }
      return "I'm your AI Tutor! I'm currently in Demo Mode because of an error: $e. Try again in a minute!";
    }
  }

  MathSolution _generateDemoSolution(String equation, String error) {
    final bool isQuotaError = error.toLowerCase().contains('quota') || error.contains('429');
    
    return MathSolution(
      equation: equation,
      answer: isQuotaError ? "Too Many Requests" : "Processing Error",
      steps: [
        SolutionStep(
          title: isQuotaError ? "🕒 Speed Limit Hit" : "Step 1", 
          content: isQuotaError 
            ? "The app is temporarily busy. Google's Free Tier allows 15 questions per minute." 
            : "The AI service encountered an issue ($error)."
        ),
        SolutionStep(
          title: "Next Step", 
          content: isQuotaError 
            ? "Please wait about 60 seconds and try again. This helps keep the service free for everyone!" 
            : "Please restart the app or check your internet connection."
        ),
      ],
      explanation: isQuotaError 
        ? "You've reached the temporary 'ceiling' of the free version. Waiting a minute will reset this limit."
        : "This is a fallback response. If this keeps happening, your API key might need attention.",
    );
  }
}

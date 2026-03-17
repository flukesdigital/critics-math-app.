
import 'package:google_generative_ai/google_generative_ai.dart';

void main() async {
  final apiKey = 'AIzaSyAr3bKhcegfVG2TSDYca22wRFJo7MXpcU8';
  // Note: The dart SDK doesn't have a direct listModels method in the GenerativeModel class,
  // it's usually done via raw HTTP if needed, but let's try to just test a few known ones.
  
  final models = ['gemini-1.5-flash', 'gemini-1.5-flash-latest', 'gemini-pro', 'gemini-1.0-pro', 'gemini-1.5-pro'];
  
  for (var modelName in models) {
    try {
      final model = GenerativeModel(model: modelName, apiKey: apiKey);
      final response = await model.generateContent([Content.text('hi')]);
      print('Model $modelName: SUCCESS -> ${response.text}');
    } catch (e) {
      print('Model $modelName: FAILED -> $e');
    }
  }
}

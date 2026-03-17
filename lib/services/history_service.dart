
import 'package:hive_flutter/hive_flutter.dart';
import '../models/solution.dart';

class HistoryService {
  static const String _boxName = 'solution_history';

  static Future<void> init() async {
    await Hive.initFlutter();
    // Registering adapters if needed, but for now we'll store as JSON strings
    await Hive.openBox(_boxName);
  }

  static Box get _box => Hive.box(_boxName);

  static Future<void> saveSolution(MathSolution solution) async {
    final key = DateTime.now().millisecondsSinceEpoch.toString();
    await _box.put(key, solution.toJson());
  }

  static List<MathSolution> getHistory() {
    return _box.values
        .map((e) => MathSolution.fromJson(Map<String, dynamic>.from(e)))
        .toList()
        .reversed
        .toList();
  }

  static Future<void> toggleFavorite(String equation, bool isFavorite) async {
    final entries = _box.toMap();
    String? keyToUpdate;
    Map<String, dynamic>? dataToUpdate;

    for (var entry in entries.entries) {
      if (entry.value['equation'] == equation) {
        keyToUpdate = entry.key;
        dataToUpdate = Map<String, dynamic>.from(entry.value);
        break;
      }
    }

    if (keyToUpdate != null && dataToUpdate != null) {
      dataToUpdate['isFavorite'] = isFavorite;
      await _box.put(keyToUpdate, dataToUpdate);
    }
  }

  static Future<void> clearHistory() async {
    await _box.clear();
  }
}

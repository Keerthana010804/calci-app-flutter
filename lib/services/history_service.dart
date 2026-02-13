import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/calculation_history.dart';

class HistoryService {
  static const String _historyKey = 'calculator_history';
  List<CalculationHistory> _history = [];
  
  List<CalculationHistory> get history => List.unmodifiable(_history);
  
  void addToHistory(String expression, String result) {
    if (expression.isNotEmpty && result.isNotEmpty && result != 'Error') {
      final historyItem = CalculationHistory(
        expression: expression,
        result: result,
        timestamp: DateTime.now(),
      );
      
      _history.insert(0, historyItem);
      
      // Keep only last 100 items
      if (_history.length > 100) {
        _history.removeRange(100, _history.length);
      }
      
      saveHistory();
    }
  }
  
  void clearHistory() {
    _history.clear();
    saveHistory();
  }
  
  Future<void> loadHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final historyJson = prefs.getString(_historyKey);
      
      if (historyJson != null && historyJson!.isNotEmpty) {
        final List<dynamic> historyList = json.decode(historyJson!);
        _history = historyList
            .map((item) => CalculationHistory.fromJson(item))
            .toList();
      } else {
        _history = [];
      }
    } catch (e) {
      // If there's an error loading, start with empty history
      _history = [];
    }
  }
  
  Future<void> saveHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final historyJson = json.encode(
        _history.map((item) => item.toJson()).toList(),
      );
      await prefs.setString(_historyKey, historyJson);
    } catch (e) {
      // If there's an error saving, continue silently
      // In production, you might want to show an error message
    }
  }
  
  CalculationHistory? getHistoryItem(int index) {
    if (index >= 0 && index < _history.length) {
      return _history[index];
    }
    return null;
  }
}

import '../utils/number_formatter.dart';

class MemoryService {
  String _memoryValue = '0';
  
  String get memoryValue => _memoryValue;
  
  void memoryClear() {
    _memoryValue = '0';
  }
  
  String memoryRecall() {
    return _memoryValue;
  }
  
  void memoryAdd(String currentValue) {
    try {
      final currentResult = currentValue.isNotEmpty ? NumberFormatter.evaluateExpression(currentValue) : '0';
      final memoryNum = double.tryParse(_memoryValue) ?? 0;
      final currentNum = double.tryParse(currentResult) ?? 0;
      _memoryValue = (memoryNum + currentNum).toString();
    } catch (e) {
      // Handle error silently
    }
  }
  
  void memorySubtract(String currentValue) {
    try {
      final currentResult = currentValue.isNotEmpty ? NumberFormatter.evaluateExpression(currentValue) : '0';
      final memoryNum = double.tryParse(_memoryValue) ?? 0;
      final currentNum = double.tryParse(currentResult) ?? 0;
      _memoryValue = (memoryNum - currentNum).toString();
    } catch (e) {
      // Handle error silently
    }
  }
}

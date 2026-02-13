import 'dart:math';
import '../constants/calculator_constants.dart';
import '../models/calculation_history.dart';
import '../utils/input_validator.dart';
import '../utils/number_formatter.dart';
import '../services/memory_service.dart';
import '../services/history_service.dart';

class CalculatorController {
  final MemoryService _memoryService = MemoryService();
  final HistoryService _historyService = HistoryService();
  
  String _input = '';
  String _result = '';
  String _mode = CalculatorConstants.basicMode;
  String _lastPressedButton = '';
  
  // Constructor to initialize history
  CalculatorController() {
    _initializeHistory();
  }
  
  // Initialize history from SharedPreferences
  Future<void> _initializeHistory() async {
    await _historyService.loadHistory();
  }
  
  // Getters
  String get input => _input;
  String get result => _result;
  String get mode => _mode;
  String get lastPressedButton => _lastPressedButton;
  String get memoryValue => _memoryService.memoryValue;
  List<CalculationHistory> get history => _historyService.history;
  
  // Setters
  set mode(String newMode) {
    _mode = newMode;
  }
  
  set lastPressedButton(String value) {
    _lastPressedButton = value;
  }
  
  void handleButtonPress(String value) {
    _lastPressedButton = value;
    
    switch (value) {
      case 'C':
        clear();
        break;
      case '⌫':
        backspace();
        break;
      case '=':
        evaluateExpression();
        break;
      case 'MC':
        _memoryService.memoryClear();
        break;
      case 'MR':
        _input += _memoryService.memoryRecall();
        break;
      case 'M+':
        _memoryService.memoryAdd(_input);
        break;
      case 'M-':
        _memoryService.memorySubtract(_input);
        break;
      case 'sin':
      case 'cos':
      case 'tan':
      case 'log':
      case 'ln':
      case '√':
        handleScientificFunction(value);
        break;
      default:
        handleNumberOrOperator(value);
        break;
    }
  }
  
  void handleNumberOrOperator(String value) {
    final newInput = _input + value;
    if (InputValidator.isValidInput(newInput)) {
      _input = newInput;
    }
  }
  
  void handleScientificFunction(String function) {
    if (_input.isEmpty) return;
    
    try {
      String expression = _input.replaceAll('×', '*').replaceAll('÷', '/');
      final value = NumberFormatter.evaluateExpression(expression);
      final num = double.tryParse(value) ?? 0;
      
      double result;
      switch (function) {
        case 'sin':
          result = sin(num * pi / 180);
          break;
        case 'cos':
          result = cos(num * pi / 180);
          break;
        case 'tan':
          result = tan(num * pi / 180);
          break;
        case 'log':
          result = log(num) / log(10);
          break;
        case 'ln':
          result = log(num);
          break;
        case '√':
          result = sqrt(num);
          break;
        default:
          return;
      }
      
      _input = NumberFormatter.format(result);
      _result = '';
    } catch (e) {
      _result = 'Error';
    }
  }
  
  void evaluateExpression() {
    if (_input.isNotEmpty && InputValidator.isValidInput(_input)) {
      try {
        String expression = _input.replaceAll('×', '*').replaceAll('÷', '/');
        _result = NumberFormatter.evaluateExpression(expression);
        _historyService.addToHistory(_input, _result);
      } catch (e) {
        _result = 'Error';
      }
    }
  }
  
  void clear() {
    _input = '';
    _result = '';
  }
  
  void backspace() {
    if (_input.isNotEmpty) {
      _input = _input.substring(0, _input.length - 1);
    }
  }
  
  void recallHistoryItem(CalculationHistory item) {
    _input = item.expression;
    _result = item.result;
  }
  
  void clearHistory() {
    _historyService.clearHistory();
  }
  
  Future<void> loadHistory() async {
    await _historyService.loadHistory();
  }
}

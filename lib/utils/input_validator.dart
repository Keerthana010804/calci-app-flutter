class InputValidator {
  static bool isValidInput(String value) {
    if (value.isEmpty) return false;
    
    // Check for invalid operator sequences
    final operators = ['+', '-', '×', '÷', '^'];
    final lastChar = value[value.length - 1];
    
    // Don't allow multiple operators in a row
    if (operators.contains(lastChar) && value.length > 1) {
      final prevChar = value[value.length - 2];
      if (operators.contains(prevChar)) {
        return false;
      }
    }
    
    // Don't start with operator (except minus for negative numbers)
    if (operators.contains(value[0]) && value[0] != '-') {
      return false;
    }
    
    return true;
  }
  
  static bool canAddOperator(String currentInput, String newOperator) {
    if (currentInput.isEmpty) return newOperator == '-';
    
    final operators = ['+', '-', '×', '÷', '^'];
    final lastChar = currentInput[currentInput.length - 1];
    
    return !operators.contains(lastChar);
  }
}

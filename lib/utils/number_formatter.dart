import 'package:math_expressions/math_expressions.dart';
import '../constants/calculator_constants.dart';

class NumberFormatter {
  static String format(double number) {
    if (number.isInfinite || number.isNaN) {
      return 'Error';
    }
    
    // Handle very large numbers with scientific notation
    if (number.abs() >= CalculatorConstants.scientificNotationThreshold) {
      return number.toStringAsExponential(4);
    }
    
    // Handle very small numbers
    if (number.abs() < CalculatorConstants.smallNumberThreshold && number != 0) {
      return number.toStringAsExponential(4);
    }
    
    // Format with commas for readability
    String formatted = number.toString();
    
    try {
      // Remove trailing .0 for whole numbers
      if (formatted.endsWith('.0')) {
        formatted = formatted.substring(0, formatted.length - 2);
      } else {
        // Limit decimal places - fix index out of range error
        if (formatted.contains('.')) {
          List<String> parts = formatted.split('.');
          if (parts.length > 1 && parts[1].length > CalculatorConstants.maxDecimalPlaces) {
            formatted = '${parts[0]}.${parts[1].substring(0, CalculatorConstants.maxDecimalPlaces)}';
          }
        }
      }
      
      // Add commas for thousands separator - only for whole numbers
      if (!formatted.contains('e') && !formatted.contains('.')) {
        int? intValue = int.tryParse(formatted);
        if (intValue != null) {
          formatted = intValue.toStringAsFixed(0).replaceAllMapped(
            RegExp(r'(?=(?!^)(\d{3})+$)'),
            (match) => ',',
          );
        }
      }
    } catch (e) {
      // If formatting fails, return basic string representation
      return number.toString();
    }
    
    return formatted;
  }
  
  static String evaluateExpression(String expression) {
    try {
      Parser p = Parser();
      Expression exp = p.parse(expression);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      
      // Format the result
      return format(eval);
    } catch (e) {
      return 'Error';
    }
  }
}

import 'package:flutter/material.dart';
import '../constants/calculator_constants.dart';
import 'calculator_button.dart';

class EnhancedButtonGrid extends StatefulWidget {
  final String lastPressedButton;
  final Function(String) onButtonPressed;
  final String mode;
  final String memoryValue;
  final bool hasHistory;

  const EnhancedButtonGrid({
    Key? key,
    required this.lastPressedButton,
    required this.onButtonPressed,
    required this.mode,
    required this.memoryValue,
    required this.hasHistory,
  }) : super(key: key);

  @override
  _EnhancedButtonGridState createState() => _EnhancedButtonGridState();
}

class _EnhancedButtonGridState extends State<EnhancedButtonGrid> {
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: CalculatorConstants.themeAnimationDuration,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end, // Align to bottom
          crossAxisAlignment: CrossAxisAlignment.stretch, // Full width
          children: _buildButtonRows(),
        ),
      ),
    );
  }

  List<Widget> _buildButtonRows() {
    switch (widget.mode) {
      case CalculatorConstants.scientificMode:
        return _buildScientificRows();
      case CalculatorConstants.memoryMode:
        return _buildMemoryRows();
      default:
        return _buildBasicRows();
    }
  }

  List<Widget> _buildBasicRows() {
    return [
      _buildButtonRow(['(', ')', 'C', '⌫'], [null, null, CalculatorConstants.clearColor, CalculatorConstants.backspaceColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['7', '8', '9', '÷'], [null, null, null, CalculatorConstants.operatorColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['4', '5', '6', '×'], [null, null, null, CalculatorConstants.operatorColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['1', '2', '3', '-'], [null, null, null, CalculatorConstants.operatorColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['0', '.', '=', '+'], [null, null, CalculatorConstants.equalsColor, CalculatorConstants.operatorColor]),
    ];
  }

  List<Widget> _buildScientificRows() {
    return [
      _buildButtonRow(['sin', 'cos', 'tan', 'C'], [CalculatorConstants.scientificColor, CalculatorConstants.scientificColor, CalculatorConstants.scientificColor, CalculatorConstants.clearColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['log', 'ln', '√', '⌫'], [CalculatorConstants.scientificColor, CalculatorConstants.scientificColor, CalculatorConstants.scientificColor, CalculatorConstants.backspaceColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['7', '8', '9', '÷'], [null, null, null, CalculatorConstants.operatorColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['4', '5', '6', '×'], [null, null, null, CalculatorConstants.operatorColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['1', '2', '3', '-'], [null, null, null, CalculatorConstants.operatorColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['0', '.', '^', '+'], [null, null, CalculatorConstants.scientificColor, CalculatorConstants.operatorColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['='], [CalculatorConstants.equalsColor]),
    ];
  }

  List<Widget> _buildMemoryRows() {
    return [
      _buildButtonRow(['MC', 'MR', 'M+', 'M-'], [CalculatorConstants.memoryColor, CalculatorConstants.memoryColor, CalculatorConstants.memoryColor, CalculatorConstants.memoryColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['(', ')', 'C', '⌫'], [null, null, CalculatorConstants.clearColor, CalculatorConstants.backspaceColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['7', '8', '9', '÷'], [null, null, null, CalculatorConstants.operatorColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['4', '5', '6', '×'], [null, null, null, CalculatorConstants.operatorColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['1', '2', '3', '-'], [null, null, null, CalculatorConstants.operatorColor]),
      SizedBox(height: CalculatorConstants.buttonRowSpacing),
      _buildButtonRow(['0', '.', '=', '+'], [null, null, CalculatorConstants.equalsColor, CalculatorConstants.operatorColor]),
    ];
  }

  Widget _buildButtonRow(List<String> buttons, List<Color?> colors) {
    return Row(
      children: List.generate(
        buttons.length,
        (index) => CalculatorButton(
          text: buttons[index],
          color: colors[index],
          isPressed: widget.lastPressedButton == buttons[index],
          onPressed: () => widget.onButtonPressed(buttons[index]),
        ),
      ),
    );
  }
}

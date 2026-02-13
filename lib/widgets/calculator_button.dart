import 'package:flutter/material.dart';
import '../constants/calculator_constants.dart';

class CalculatorButton extends StatelessWidget {
  final String text;
  final Color? color;
  final bool isPressed;
  final VoidCallback onPressed;

  const CalculatorButton({
    Key? key,
    required this.text,
    this.color,
    required this.isPressed,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Responsive sizing based on screen width
    double buttonPadding;
    double innerPadding;
    double fontSize;
    double borderRadius;
    
    if (screenWidth < CalculatorConstants.smallScreenBreakpoint) {
      // Small screens (mobile) - much larger text
      buttonPadding = screenWidth * 0.003;
      innerPadding = screenWidth * 0.015;
      fontSize = screenWidth * 0.05; // Increased from 0.03 to 0.05 (67% larger)
      borderRadius = screenWidth * 0.01;
    } else if (screenWidth < CalculatorConstants.mediumScreenBreakpoint) {
      // Medium screens (tablet) - larger text
      buttonPadding = screenWidth * 0.004;
      innerPadding = screenWidth * 0.02;
      fontSize = screenWidth * 0.045; // Increased from 0.035 to 0.045 (28% larger)
      borderRadius = screenWidth * 0.012;
    } else {
      // Large screens (desktop) - slightly larger text
      buttonPadding = CalculatorConstants.buttonPaddingRatio * screenWidth;
      innerPadding = CalculatorConstants.buttonInnerPaddingRatio * screenWidth;
      fontSize = screenWidth * 0.035; // Increased from default ratio
      borderRadius = CalculatorConstants.buttonBorderRadiusRatio * screenWidth;
    }
    
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(buttonPadding),
        child: AnimatedContainer(
          duration: CalculatorConstants.buttonAnimationDuration,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(16),
              splashColor: Colors.white.withOpacity(0.3),
              highlightColor: Colors.white.withOpacity(0.2),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      (color ?? Theme.of(context).primaryColorDark),
                      (color ?? Theme.of(context).primaryColorDark).withOpacity(0.85),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: isPressed ? 4 : 8,
                      offset: Offset(0, isPressed ? 2 : 4),
                    ),
                  ],
                ),
                child: AnimatedScale(
                  scale: isPressed ? 0.96 : 1.0,
                  duration: CalculatorConstants.buttonAnimationDuration,
                  child: Container(
                    padding: EdgeInsets.all(innerPadding),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        text,
                        style: TextStyle(
                          fontSize: fontSize,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

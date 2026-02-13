import 'package:flutter/material.dart';
import '../constants/calculator_constants.dart';

class CalculatorDisplay extends StatelessWidget {
  final String input;
  final String result;
  final double screenWidth;
  final double screenHeight;
  final bool isDark;

  const CalculatorDisplay({
    Key? key,
    required this.input,
    required this.result,
    required this.screenWidth,
    required this.screenHeight,
    required this.isDark,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = screenWidth < CalculatorConstants.smallScreenBreakpoint;
    final isMediumScreen = screenWidth < CalculatorConstants.mediumScreenBreakpoint;
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.surface,
            Theme.of(context).colorScheme.surface.withOpacity(0.95),
          ],
        ),
        borderRadius: BorderRadius.circular(isSmallScreen ? 16 : 20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Input display with enhanced styling
          AnimatedContainer(
            duration: CalculatorConstants.textAnimationDuration,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                input.isEmpty ? '0' : input,
                style: TextStyle(
                  fontSize: isSmallScreen ? 28 : isMediumScreen ? 32 : 36,
                  fontWeight: FontWeight.w300,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  letterSpacing: 1.2,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ),
          
          SizedBox(height: isSmallScreen ? 8 : 12),
          
          // Result display with enhanced styling
          AnimatedContainer(
            duration: CalculatorConstants.textAnimationDuration,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                result.isEmpty ? '0' : result,
                style: TextStyle(
                  fontSize: isSmallScreen ? 36 : isMediumScreen ? 42 : 48,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onSurface,
                  letterSpacing: 0.5,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 2,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

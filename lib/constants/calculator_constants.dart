import 'package:flutter/material.dart';

// Constants for better maintainability
class CalculatorConstants {
  // Colors
  static const Color operatorColor = Colors.orange;
  static const Color clearColor = Colors.red;
  static const Color backspaceColor = Colors.redAccent;
  static const Color equalsColor = Colors.greenAccent;
  static const Color memoryColor = Colors.purple;
  static const Color scientificColor = Colors.blue;
  
  // Number formatting
  static const int maxDecimalPlaces = 8;
  static const double scientificNotationThreshold = 1e10;
  static const double smallNumberThreshold = 1e-10;
  
  // Animation durations
  static const Duration buttonAnimationDuration = Duration(milliseconds: 150);
  static const Duration textAnimationDuration = Duration(milliseconds: 200);
  static const Duration themeAnimationDuration = Duration(milliseconds: 300);
  
  // Layout constants - ultra conservative for perfect fit
  static const double displayFlexRatio = 2.2; // Give display more space
  static const double buttonGridFlexRatio = 2.8; // Reduce button grid space
  static const double buttonPaddingRatio = 0.004; // Ultra reduced
  static const double buttonInnerPaddingRatio = 0.02; // Ultra reduced
  static const double buttonBorderRadiusRatio = 0.012; // Ultra reduced
  static const double buttonFontSizeRatio = 0.035; // Ultra reduced
  static const double displayPaddingRatio = 0.025; // Ultra reduced
  static const double displayInputFontSizeRatio = 0.055; // Ultra reduced
  static const double displayResultFontSizeRatio = 0.075; // Ultra reduced
  static const double displaySpacingRatio = 0.005; // Ultra reduced
  static const double buttonRowSpacing = 0.5; // Ultra reduced
  
  // Calculator modes
  static const String basicMode = 'basic';
  static const String scientificMode = 'scientific';
  static const String memoryMode = 'memory';
  
  // Responsive breakpoints
  static const double smallScreenBreakpoint = 600;
  static const double mediumScreenBreakpoint = 900;
  static const double largeScreenBreakpoint = 1200;
}

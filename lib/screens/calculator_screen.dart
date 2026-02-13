import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/calculator_constants.dart';
import '../widgets/calculator_display.dart';
import '../widgets/enhanced_button_grid.dart';
import '../controllers/calculator_controller.dart';
import 'history_screen.dart';

class CalculatorScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const CalculatorScreen({required this.onToggleTheme});

  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  late CalculatorController _controller;
  bool _showHistoryScreen = false;

  @override
  void initState() {
    super.initState();
    _controller = CalculatorController();
  }

  void _handleButtonPress(String value) {
    HapticFeedback.lightImpact();
    
    setState(() {
      _controller.handleButtonPress(value);
      
      // Reset pressed button after animation
      Future.delayed(CalculatorConstants.buttonAnimationDuration, () {
        if (mounted) {
          setState(() {
            _controller.lastPressedButton = '';
          });
        }
      });
    });
  }

  void _navigateToHistory() {
    HapticFeedback.lightImpact();
    setState(() {
      _showHistoryScreen = true;
    });
  }

  void _navigateBackToCalculator() {
    HapticFeedback.lightImpact();
    setState(() {
      _showHistoryScreen = false;
    });
  }

  Widget _buildModeButton(String mode, String label) {
    final isSelected = _controller.mode == mode;
    
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _controller.mode = mode;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected 
            ? Theme.of(context).primaryColor 
            : Theme.of(context).colorScheme.surface,
        foregroundColor: isSelected 
            ? Theme.of(context).colorScheme.onPrimary 
            : Theme.of(context).colorScheme.onSurface,
        textStyle: Theme.of(context).textTheme.labelMedium,
      ),
      child: Text(label),
    );
  }

  void _handleClearHistory() {
    setState(() {
      _controller.clearHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    // If showing history screen, return it
    if (_showHistoryScreen) {
      return HistoryScreen(
        history: _controller.history,
        onHistoryTap: (item) {
          _controller.recallHistoryItem(item);
          _navigateBackToCalculator();
        },
        onClearHistory: _handleClearHistory,
        onBackPressed: _navigateBackToCalculator,
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < CalculatorConstants.smallScreenBreakpoint;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: CallbackShortcuts(
          bindings: {
            const SingleActivator(LogicalKeyboardKey.numpadEnter): () => _controller.handleButtonPress('='),
            const SingleActivator(LogicalKeyboardKey.enter): () => _controller.handleButtonPress('='),
            const SingleActivator(LogicalKeyboardKey.escape): () => _controller.handleButtonPress('C'),
            const SingleActivator(LogicalKeyboardKey.backspace): () => _controller.handleButtonPress('⌫'),
            const SingleActivator(LogicalKeyboardKey.delete): () => _controller.handleButtonPress('C'),
            const SingleActivator(LogicalKeyboardKey.keyH): () => _navigateToHistory(),
          },
          child: Focus(
            autofocus: true,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Theme.of(context).scaffoldBackgroundColor,
                    Theme.of(context).scaffoldBackgroundColor.withOpacity(0.95),
                  ],
                ),
              ),
              child: Column(
                children: [
                  // Enhanced header with theme toggle and history button
                  Container(
                    padding: EdgeInsets.all(isSmallScreen ? 12 : 20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface.withOpacity(0.8),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                      border: Border(
                        bottom: BorderSide(
                          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Enhanced history button
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Theme.of(context).colorScheme.primary.withOpacity(0.1),
                                Theme.of(context).colorScheme.primary.withOpacity(0.05),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: IconButton(
                            onPressed: _navigateToHistory,
                            icon: Icon(
                              Icons.history,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            tooltip: 'View History',
                          ),
                        ),
                        
                        // Enhanced mode selector
                        if (isSmallScreen)
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Theme.of(context).colorScheme.surface,
                                  Theme.of(context).colorScheme.surface.withOpacity(0.95),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
                                  blurRadius: 6,
                                  offset: Offset(0, 3),
                                ),
                              ],
                              border: Border.all(
                                color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: DropdownButton<String>(
                              value: _controller.mode,
                              underline: SizedBox(),
                              icon: Icon(
                                Icons.arrow_drop_down,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                              dropdownColor: Theme.of(context).colorScheme.surface,
                              items: [
                                DropdownMenuItem(
                                  value: CalculatorConstants.basicMode,
                                  child: Text(
                                    'Basic',
                                    style: TextStyle(
                                      color: Theme.of(context).colorScheme.onSurface,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                DropdownMenuItem(
                                  value: CalculatorConstants.scientificMode,
                                  child: Text(
                                    'Scientific',
                                    style: TextStyle(
                                      color: Theme.of(context).colorScheme.onSurface,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                DropdownMenuItem(
                                  value: CalculatorConstants.memoryMode,
                                  child: Text(
                                    'Memory',
                                    style: TextStyle(
                                      color: Theme.of(context).colorScheme.onSurface,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                )
                              ],
                              onChanged: (String? newMode) {
                                if (newMode != null) {
                                  setState(() {
                                    _controller.mode = newMode;
                                  });
                                }
                              },
                            ),
                          )
                        else
                          Row(
                            children: [
                              _buildModeButton(CalculatorConstants.basicMode, 'Basic'),
                              SizedBox(width: 12),
                              _buildModeButton(CalculatorConstants.scientificMode, 'Scientific'),
                              SizedBox(width: 12),
                              _buildModeButton(CalculatorConstants.memoryMode, 'Memory'),
                            ],
                          ),
                        
                        // Enhanced theme toggle
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                                Theme.of(context).colorScheme.secondary.withOpacity(0.05),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Theme.of(context).colorScheme.secondary.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: IconButton(
                            onPressed: widget.onToggleTheme,
                            icon: Icon(
                              Icons.brightness_6,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                            tooltip: 'Toggle Theme',
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  // Display
                  Expanded(
                    flex: CalculatorConstants.displayFlexRatio.toInt(),
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: isSmallScreen ? 16 : 24),
                      child: CalculatorDisplay(
                        input: _controller.input,
                        result: _controller.result,
                        screenWidth: screenWidth,
                        screenHeight: MediaQuery.of(context).size.height,
                        isDark: isDark,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  // Button grid
                  Expanded(
                    flex: CalculatorConstants.buttonGridFlexRatio.toInt(),
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: isSmallScreen ? 16 : 24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Theme.of(context).colorScheme.surface.withOpacity(0.5),
                            Theme.of(context).colorScheme.surface.withOpacity(0.3),
                          ],
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: EnhancedButtonGrid(
                        key: ValueKey('buttonGrid_${_controller.mode}'), 
                        lastPressedButton: _controller.lastPressedButton,
                        onButtonPressed: _handleButtonPress,
                        mode: _controller.mode,
                        memoryValue: _controller.memoryValue,
                        hasHistory: _controller.history.isNotEmpty,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

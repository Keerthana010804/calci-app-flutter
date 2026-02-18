# 🧮 QuickSum - Calculator App

A simple and responsive Calculator App built using Flutter as a learning project.
This app supports basic, scientific, and memory calculations with a clean UI and dark mode support.

## ✨ Features

### 🎯 Calculator Modes
- **Basic Mode**: Addition, Subtraction, Multiplication, Division
- **Scientific Mode**: sin, cos, tan, log, ln, square root, power
- **Memory Mode**: Memory operations (MC, MR, M+, M-)

### 🎨 UI & Experience
- Responsive layout for mobile and desktop
- Dark & Light theme support
- Button press animations
- Haptic feedback on button tap

### 💾 History
- Saves recent calculations
- View and reuse previous results
- Clear history option

## 🛠️ Built With
- Flutter
- Dart
- Material Design
- SharedPreferences (for history storage)
- math_expressions package


## 📱 Usage Guide

### Basic Calculator
1. **Enter numbers** using number buttons (0-9)
2. **Perform operations** using operator buttons (+, -, ×, ÷, ^)
3. **Clear input** using 'C' button
4. **Get results** using '=' button

### Scientific Calculator
1. **Switch to Scientific Mode** using dropdown or mode button
2. **Use advanced functions**:
   - Trigonometric: sin, cos, tan
   - Logarithmic: log, ln
   - Power: x², x³, √
   - Constants: π, e

### Memory Functions
1. **Switch to Memory Mode** 
2. **Store values**:
   - **M+**: Add current result to memory
   - **M-**: Subtract current result from memory
3. **Manage memory**:
   - **MR**: Recall stored memory value
   - **MC**: Clear memory to zero

## 🏗️ Architecture

### Project Structure
```
lib/
├── constants/
│   └── calculator_constants.dart     # App constants and breakpoints
├── controllers/
│   └── calculator_controller.dart  # Business logic and state management
├── models/
│   └── calculation_history.dart   # History data model
├── screens/
│   ├── calculator_screen.dart      # Main calculator interface
│   └── history_screen.dart        # History display screen
├── services/
│   ├── history_service.dart        # History persistence (SharedPreferences)
│   └── memory_service.dart        # Memory operations management
├── utils/
│   ├── input_validator.dart        # Input validation logic
│   └── number_formatter.dart       # Number formatting and evaluation
└── widgets/
    ├── calculator_button.dart       # Reusable calculator button
    ├── calculator_display.dart      # Result display component
    └── enhanced_button_grid.dart   # Responsive button layouts
```
### 🚀 Getting Started
### Prerequisites

- Flutter SDK
- Dart SDK

### Installation
1. **Clone the repository**

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### 🎯 Purpose of This Project

- Learn Flutter UI development
- Practice state management
- Understand responsive layouts
- Work with SharedPreferences
- Improve clean architecture skills

### 📸 Screenshots

<img width="977" height="627" alt="calci-app1" src="https://github.com/user-attachments/assets/f900de2b-6bd9-4be0-ba63-06748e8670e6" />

<img width="977" height="627" alt="calci-app2" src="https://github.com/user-attachments/assets/94fd0408-1752-4d71-924a-25b15e23b612" />

<img width="977" height="627" alt="calci-app3" src="https://github.com/user-attachments/assets/ee0a2fae-6869-41fb-a897-a226b6d91519" />

<img width="977" height="627" alt="calci-app4" src="https://github.com/user-attachments/assets/a109a545-a3ea-47c5-a97e-0b19cf7caa56" />

## 📄 License

This project is licensed under the MIT License.

## 👨‍💻 Author

**Keerthana** - *Flutter Developer*

- Email: keerthana010804@gmail.com

**⭐ This project was built as part of my Flutter learning journey.**
**⭐ If you like this project, please give it a star on GitHub!**

Made with ❤️ using Flutter



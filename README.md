# Flutter Temperature Converter

A simple temperature converter app built using Flutter.  
This project converts temperature values between Celsius and Fahrenheit and was created for practice.

## Features
- Enter temperature value
- Select conversion type using dropdown:
  - Celsius → Fahrenheit
  - Fahrenheit → Celsius
- Converts temperature using standard formulas
- Displays result with correct unit (°C / °F)
- Input validation:
  - Empty input not allowed
  - Safe number parsing (no app crash)
- Keyboard overflow handled using scroll view

## Conversion Formulas
- Celsius to Fahrenheit:
F = (C × 9/5) + 32

- Fahrenheit to Celsius:
C = (F − 32) × 5/9


## Flutter Concepts Used
- StatefulWidget
- setState
- TextField & TextEditingController
- DropdownButtonFormField
- Conditional UI rendering
- SingleChildScrollView
- Basic validation & try-catch

## Author
Faisal
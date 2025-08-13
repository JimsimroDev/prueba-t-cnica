import 'package:flutter/material.dart';

const Color _customColor = Color(0xFFF1E170);
const List<Color> _colorsTheme = [
  _customColor,
  Color(0xFFE016E0),
  Color(0xFF82D2CF),
  Colors.deepPurpleAccent,
  Colors.deepPurple,
  Colors.pink,
  Colors.pinkAccent,
  Colors.purpleAccent,
  Color(0xFFCC88C7),
  Color(0xFF4F084F),
  Color(0xFF010408),
];

class AppTheme {
  final int selectedColor;

  AppTheme({this.selectedColor = 0})
    : assert(
        selectedColor >= 0 && selectedColor <= _colorsTheme.length - 1,
        'El color teiene que estar entre 0 y ${_colorsTheme.length - 1}',
      );

  ThemeData theme() {
    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      colorSchemeSeed: _colorsTheme[selectedColor],
    );
  }
}

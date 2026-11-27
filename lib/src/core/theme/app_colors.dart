import 'package:flutter/material.dart';

abstract final class AppColors {
  // ── Primary ──
  static const blue = Color(0xFF40BFFF);
  static const red = Color(0xFFFB7181);
  static const yellow = Color(0xFFFFC833);
  static const green = Color(0xFF53D1B6);
  static const purple = Color(0xFF5C61F4);

  // ── Neutral ──
  static const dark = Color(0xFF02103C);
  static const grey = Color(0xFF9098B1);
  static const light = Color(0xFFEBF0FF);

  // ── Background ──
  static const white = Color(0xFFFFFFFF);

  // ── Color Schemes ──
  static const lightScheme = ColorScheme.light(
    primary: blue,
    onPrimary: white,
    secondary: purple,
    onSecondary: white,
    tertiary: green,
    onTertiary: white,
    error: red,
    onError: white,
    surface: white,
    onSurface: dark,
    surfaceContainerHighest: light,
    outline: grey,
  );

  static const darkScheme = ColorScheme.dark(
    primary: blue,
    onPrimary: dark,
    secondary: purple,
    onSecondary: white,
    tertiary: green,
    onTertiary: dark,
    error: red,
    onError: dark,
    surface: dark,
    onSurface: white,
    surfaceContainerHighest: Color(0xFF2A3A6B),
    outline: grey,
  );
}

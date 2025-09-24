import 'package:flutter/material.dart';

class AppTheme {
  // Color Palette
  static const Color primaryColor = Color(0xFF4CAF50); // Green
  static const Color secondaryColor = Color(0xFF2196F3); // Blue
  static const Color accentColor = Color(0xFFFF9800); // Orange
  static const Color backgroundColor = Color(0xFFF5F5F5); // Light Grey
  static const Color surfaceColor = Color(0xFFFFFFFF); // White
  static const Color textPrimaryColor = Color(0xFF212121); // Dark Grey
  static const Color textSecondaryColor = Color(0xFF757575); // Medium Grey
  static const Color errorColor = Color(0xFFF44336); // Red
  static const Color successColor = Color(0xFF8BC34A); // Light Green

  // Spacing
  static const Spacing spacing = Spacing();

  // Text Themes (using Roboto as the font family, though Flutter defaults to it)
  static const TextTheme lightTextTheme = TextTheme(
    headlineLarge: TextStyle(
        fontSize: 24.0,
        fontWeight: FontWeight.w700, // bold
        color: textPrimaryColor),
    headlineMedium: TextStyle(
        fontSize: 20.0,
        fontWeight: FontWeight.w700, // bold
        color: textPrimaryColor),
    bodyLarge: TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.w400, // regular
        color: textPrimaryColor),
    bodyMedium: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w400, // regular
        color: textPrimaryColor),
    bodySmall: TextStyle(
        fontSize: 12.0,
        fontWeight: FontWeight.w400, // regular
        color: textSecondaryColor),
    labelLarge: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w500, // medium
        color: textPrimaryColor),
  );

  static ThemeData lightTheme = ThemeData(
    primaryColor: primaryColor,
    hintColor: accentColor,
    scaffoldBackgroundColor: backgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: surfaceColor,
      foregroundColor: textPrimaryColor,
      elevation: 2,
      centerTitle: false,
    ),
    textTheme: lightTextTheme,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: surfaceColor,
      background: backgroundColor,
      error: errorColor,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: textPrimaryColor,
      onBackground: textPrimaryColor,
      onError: Colors.white,
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: primaryColor,
      textTheme: ButtonTextTheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.0), // Rounded corners for buttons
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.0), // Rounded corners for buttons
        ),
        padding: EdgeInsets.symmetric(horizontal: spacing.padding, vertical: spacing.padding / 1.5),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500, // medium
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: secondaryColor,
      ),
    ),
    cardTheme: CardThemeData( // Changed from CardTheme to CardThemeData
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0), // Rounded corners for cards (8-16px radius)
      ),
      margin: EdgeInsets.all(spacing.margin), // Margin 8px
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0), // Rounded corners for input fields
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: primaryColor, width: 2.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: errorColor, width: 2.0),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: errorColor, width: 2.0),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: spacing.padding, vertical: spacing.padding / 1.5), // Padding 16px
      hintStyle: const TextStyle(color: textSecondaryColor),
      labelStyle: const TextStyle(color: textPrimaryColor),
      errorStyle: const TextStyle(color: errorColor),
    ),
    // Add more theme properties as needed
  );
}

class Spacing {
  const Spacing();
  final double extraSmall = 4.0;
  final double small = 8.0;
  final double medium = 16.0;
  final double large = 24.0;
  final double extraLarge = 32.0;

  // Common spacing values
  double get padding => medium; // Default padding
  double get margin => small; // Default margin
}
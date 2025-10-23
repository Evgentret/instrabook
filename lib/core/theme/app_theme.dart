// core/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  // Основные цвета
  static const Color primaryBlue = Color(0xFF2196F3);      // Голубой
  static const Color primaryDarkBlue = Color(0xFF1976D2);  // Синий
  static const Color accentBlue = Color(0xFF03A9F4);       // Светло-голубой
  static const Color deepBlue = Color(0xFF0D47A1);         // Темно-синий

  // Дополнительные цвета
  static const Color snowWhite = Color(0xFFF5F5F5);
  static const Color iceBlue = Color(0xFFE3F2FD);
  static const Color winterGray = Color(0xFFECEFF1);
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningOrange = Color(0xFFFF9800);
  static const Color errorRed = Color(0xFFF44336);

  // Градиенты
  static LinearGradient get mainGradient => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, primaryDarkBlue],
  );

  static LinearGradient get buttonGradient => const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [accentBlue, primaryBlue],
  );

  static LinearGradient get cardGradient => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [iceBlue, snowWhite],
  );

  // Тема для светлого режима
  static ThemeData get lightTheme {
    return ThemeData(
      // Основные цвета
      primaryColor: primaryBlue,
      colorScheme: const ColorScheme.light(
        primary: primaryBlue,
        onPrimary: Colors.white,
        secondary: accentBlue,
        onSecondary: Colors.white,
        surface: snowWhite,
        onSurface: Colors.black87,
        surfaceContainer: Colors.white,
        error: errorRed,
        onError: Colors.white,
        brightness: Brightness.light,
      ),

      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryDarkBlue,
        foregroundColor: Colors.white,
        elevation: 4,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),

      // Кнопки
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryDarkBlue,
          textStyle: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryBlue,
          side: const BorderSide(color: primaryBlue),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),

      // Карточки
      cardTheme: const CardThemeData(
        color: snowWhite,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        margin: EdgeInsets.all(8),
      ),

      // Поля ввода
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: winterGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: winterGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryBlue, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: errorRed),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: errorRed, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),

      // Иконки
      iconTheme: const IconThemeData(
        color: primaryDarkBlue,
        size: 24,
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: winterGray,
        thickness: 1,
        space: 1,
      ),

      // Progress Indicator
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: primaryBlue,
        linearTrackColor: iceBlue,
      ),

      // Floating Action Button
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 4,
      ),

      // Bottom Navigation Bar
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: snowWhite,
        selectedItemColor: primaryBlue,
        unselectedItemColor: winterGray,
        elevation: 8,
      ),

      // Chip
      chipTheme: const ChipThemeData(
        backgroundColor: iceBlue,
        selectedColor: primaryBlue,
        secondarySelectedColor: primaryBlue,
        labelStyle: TextStyle(color: Colors.black87),
        secondaryLabelStyle: TextStyle(color: Colors.white),
        brightness: Brightness.light,
        padding: EdgeInsets.symmetric(horizontal: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),

      // Tab Bar
      tabBarTheme: const TabBarThemeData(
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(color: primaryBlue, width: 3),
        ),
        labelColor: primaryBlue,
        unselectedLabelColor: winterGray,
        labelStyle: TextStyle(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.normal,
        ),
      ),

      // Text Theme
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: primaryDarkBlue,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: primaryDarkBlue,
        ),
        displaySmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: primaryDarkBlue,
        ),
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: primaryDarkBlue,
        ),
        headlineSmall: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: primaryDarkBlue,
        ),
        titleLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
        titleMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
        titleSmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.black54,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: Colors.black87,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: Colors.black87,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          color: Colors.black54,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        labelSmall: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: Colors.black54,
        ),
      ),

      useMaterial3: true,
    );
  }

  // Тема для темного режима
  static ThemeData get darkTheme {
    return ThemeData(
      // Основные цвета для темного режима
      primaryColor: primaryBlue,
      colorScheme: const ColorScheme.dark(
        primary: primaryBlue,
        onPrimary: Colors.white,
        secondary: accentBlue,
        onSecondary: Colors.white,
        surface: Color(0xFF121212),
        onSurface: Colors.white,
        surfaceContainer: Color(0xFF1E1E1E),
        error: errorRed,
        onError: Colors.white,
        brightness: Brightness.dark,
      ),

      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: deepBlue,
        foregroundColor: Colors.white,
        elevation: 4,
        centerTitle: true,
      ),

      // Карточки
      cardTheme: const CardThemeData(
        color: Color(0xFF2D2D2D),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        margin: EdgeInsets.all(8),
      ),

      // Поля ввода
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF2D2D2D),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryBlue, width: 2),
        ),
      ),

      useMaterial3: true,
    );
  }

  // Дополнительные стили для конкретных элементов
  static BoxDecoration get selectedTimeSlotDecoration => BoxDecoration(
    gradient: buttonGradient,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: primaryBlue.withOpacity(0.3),
        blurRadius: 8,
        offset: const Offset(0, 2),
      ),
    ],
  );

  static BoxDecoration get availableTimeSlotDecoration => BoxDecoration(
    color: iceBlue,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: primaryBlue.withOpacity(0.3)),
  );

  static BoxDecoration get instructorCardDecoration => BoxDecoration(
    gradient: cardGradient,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: const Color(0xFF2196F3).withOpacity(0.1),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static BoxDecoration get qrCodeContainerDecoration => BoxDecoration(
    gradient: mainGradient,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: primaryDarkBlue.withOpacity(0.3),
        blurRadius: 15,
        offset: const Offset(0, 5),
      ),
    ],
  );

  // Текст стили для специфических элементов
  static TextStyle get priceTextStyle => const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: primaryDarkBlue,
  );

  static TextStyle get durationTextStyle => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: primaryBlue,
  );

  static TextStyle get instructorNameTextStyle => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: primaryDarkBlue,
  );

  static TextStyle get instructorTypeTextStyle => const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: primaryBlue,
  );

  static TextStyle get serviceTitleTextStyle => const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: primaryDarkBlue,
  );

  static TextStyle get serviceDescriptionTextStyle => const TextStyle(
    fontSize: 14,
    color: Colors.black54,
    height: 1.4,
  );

  // Методы для создания цветов с правильной прозрачностью
  static Color primaryBlueWithOpacity(double opacity) {
    return Color.lerp(Colors.transparent, primaryBlue, opacity) ?? primaryBlue;
  }

  static Color primaryDarkBlueWithOpacity(double opacity) {
    return Color.lerp(Colors.transparent, primaryDarkBlue, opacity) ?? primaryDarkBlue;
  }
}
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_bloc_app/constants/app_colors.dart';
import 'package:my_bloc_app/constants/app_theme_extension.dart';

class AppTheme {
  static ThemeData get light => _buildTheme(
        brightness: Brightness.light,
        extension: AppThemeExtension.light,
      );

  static ThemeData get dark => _buildTheme(
        brightness: Brightness.dark,
        extension: AppThemeExtension.dark,
      );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required AppThemeExtension extension,
  }) {
    final isLight = brightness == Brightness.light;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
      surface: extension.surface,
      error: extension.error,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: extension.scaffoldBackground,
      extensions: [extension],
      textTheme: isLight
          ? GoogleFonts.interTextTheme()
          : GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: extension.surface,
        foregroundColor: extension.textPrimary,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: extension.textPrimary),
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: extension.drawerBackground,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: extension.textPrimary,
        textColor: extension.textPrimary,
      ),
      dividerTheme: DividerThemeData(
        color: extension.textSecondary.withValues(alpha: 0.2),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: extension.surface,
        labelStyle: TextStyle(color: extension.textSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: extension.textPrimary,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          side: BorderSide(color: extension.textSecondary.withValues(alpha: 0.4)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      cardTheme: CardThemeData(
        color: extension.surface,
        elevation: isLight ? 1 : 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

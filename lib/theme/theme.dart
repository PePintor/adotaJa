import 'package:flutter/material.dart';

// Paleta de cores
class AppColors {
  static const laranjaVibrante = Color(0xFFFF7A00);
  static const amareloGema = Color(0xFFFFC300);
  static const azulProfundo = Color(0xFF1C3F5E);
  static const cremeClaro = Color(0xFFFFF9E6);

  static Color? get cinzaClaro => null;
}

// Estilos de texto
class AppTextStyles {
  static const label = TextStyle(
    color: AppColors.azulProfundo,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const titulo = TextStyle(
    color: AppColors.azulProfundo,
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  static const botao = TextStyle(
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static TextStyle? get subtitulo => null;
}

// Tema principal do app
final ThemeData appTheme = ThemeData(
  primaryColor: AppColors.laranjaVibrante,
  scaffoldBackgroundColor: AppColors.cremeClaro,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.laranjaVibrante,
    primary: AppColors.laranjaVibrante,
    secondary: AppColors.amareloGema,
    background: AppColors.cremeClaro,
    onBackground: AppColors.azulProfundo,
    onPrimary: Colors.white,
  ),
  textTheme: const TextTheme(
    bodyLarge: AppTextStyles.label,  
    bodyMedium: AppTextStyles.label,  
    titleLarge: AppTextStyles.titulo,
    labelLarge: AppTextStyles.botao,
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.laranjaVibrante,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: AppTextStyles.botao,
    ),
  ),
);

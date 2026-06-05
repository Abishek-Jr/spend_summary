import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppColors {
  static const bg          = Color(0xFF09060F);
  static const surface     = Color(0xFF110D1C);
  static const surfaceHi   = Color(0xFF1A1530);
  static const surfaceCard = Color(0xFF1E1836);
  static const border      = Color(0xFF2C2448);
  static const primary     = Color(0xFF00D4FF);
  static const primaryDim  = Color(0xFF009AB8);
  static const primaryGlow = Color(0x2200D4FF);
  static const secondary    = Color(0xFF9B5CFF);
  static const secondaryDim = Color(0xFF6B35CC);
  static const secondaryGlow= Color(0x229B5CFF);
  static const accent      = Color(0xFFFFD166);
  static const accentGlow  = Color(0x22FFD166);
  static const positive    = Color(0xFF06D6A0);
  static const negative    = Color(0xFFFF4D6D);
  static const warning     = Color(0xFFFFB703);
  static const textHigh    = Color(0xFFF0EAFF);
  static const textMid     = Color(0xFF8B7BAE);
  static const textLow     = Color(0xFF3D3160);
  static const catFood     = Color(0xFFFF6B8A);
  static const catTravel   = Color(0xFF00D4FF);
  static const catShop     = Color(0xFFFFD166);
  static const catFun      = Color(0xFF9B5CFF);
  static const catHealth   = Color(0xFF06D6A0);
  static const catBills    = Color(0xFF4CC9F0);
  static const catSubs     = Color(0xFFF72585);
  static const catOther    = Color(0xFF7B8DB8);
}

abstract final class AppTheme {
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.surface,
      onPrimary: AppColors.bg,
      onSurface: AppColors.textHigh,
    ),
    textTheme: GoogleFonts.plusJakartaSansTextTheme(
      ThemeData.dark().textTheme,
    ),
    useMaterial3: true,
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
  );

  static const statusBar = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: AppColors.surface,
    systemNavigationBarIconBrightness: Brightness.light,
  );
}
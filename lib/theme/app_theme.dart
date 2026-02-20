import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Kosovo & Balkan 2. el pazar uygulaması - renk paleti ve tema.
class AppTheme {
  AppTheme._();

  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color pureBlack = Color(0xFF000000);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color grayText = Color(0xFF9E9E9E);
  static const Color notificationBadge = Color(0xFFE53935);
  /// Beğenilen kalp rengi (#ff385c)
  static const Color favoriteRed = Color(0xFFFF385C);
  /// Mesajlarda aktif/çevrimiçi göstergesi
  static const Color activeGreen = Color(0xFF22C55E);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: pureBlack,
        onPrimary: pureWhite,
        surface: pureWhite,
        onSurface: pureBlack,
        surfaceContainerHighest: lightGray,
      ),
      scaffoldBackgroundColor: pureWhite,
      appBarTheme: AppBarTheme(
        backgroundColor: pureWhite,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: pureBlack,
        ),
        iconTheme: const IconThemeData(color: pureBlack),
      ),
      textTheme: GoogleFonts.interTextTheme().apply(
        bodyColor: pureBlack,
        displayColor: pureBlack,
      ),
    );
  }
}

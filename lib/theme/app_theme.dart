import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../motion/motion_tokens.dart';

/// Transisi halaman Material 3 Expressive dengan kurva tenang (rossark-motion-skill):
/// masuk memakai AppMotion.open, keluar memakai AppMotion.exit, tanpa teleport.
class _ExpressivePageTransitionsBuilder extends PageTransitionsBuilder {
  const _ExpressivePageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (AppMotion.reduceMotion(context)) {
      return child;
    }

    final curved = CurvedAnimation(
      parent: animation,
      curve: AppMotion.open,
      reverseCurve: AppMotion.exit,
    );

    final slideAnimation = Tween<Offset>(
      begin: const Offset(AppMotion.pageSlideDx, 0),
      end: Offset.zero,
    ).animate(curved);

    final scaleAnimation = Tween<double>(
      begin: AppMotion.enterScale,
      end: 1.0,
    ).animate(curved);

    final secondaryCurved = CurvedAnimation(
      parent: secondaryAnimation,
      curve: AppMotion.open,
      reverseCurve: AppMotion.exit,
    );

    final exitSlide = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(-0.02, 0),
    ).animate(secondaryCurved);

    return SlideTransition(
      position: exitSlide,
      child: FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: scaleAnimation,
          child: SlideTransition(position: slideAnimation, child: child),
        ),
      ),
    );
  }
}

/// Palet warna dan tema StudyLog: #1C1C1C (Charcoal), #F5F5F5 (Off-White),
/// #B8141B (Crimson), dan tipografi Bitter di seluruh aplikasi.
class AppTheme {
  static const String fontFamily = 'Bitter';

  // Brand Palette
  static const Color charcoal = Color(0xFF1C1C1C);
  static const Color offWhite = Color(0xFFF5F5F5);
  static const Color crimson = Color(0xFFB8141B);

  /// Menyesuaikan warna kategori agar tetap terbaca baik pada Light maupun Dark mode.
  static Color adaptiveCategoryColor(Color raw, Brightness brightness) {
    if (brightness == Brightness.dark) {
      return Color.lerp(raw, offWhite, 0.42)!;
    }
    return raw;
  }

  static ThemeData get lightTheme {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: crimson,
          brightness: Brightness.light,
        ).copyWith(
          primary: charcoal,
          onPrimary: offWhite,
          primaryContainer: const Color(0xFFE2E2E2),
          onPrimaryContainer: charcoal,
          primaryFixed: const Color(0xFFE2E2E2),
          onPrimaryFixed: charcoal,
          secondary: const Color(0xFF3A3A3A),
          onSecondary: offWhite,
          secondaryContainer: const Color(0xFFEBEBEB),
          onSecondaryContainer: charcoal,
          onSecondaryFixedVariant: const Color(0xFF3A3A3A),
          tertiary: crimson,
          onTertiary: offWhite,
          tertiaryContainer: const Color(0xFFE6E6E6),
          onTertiaryContainer: charcoal,
          error: crimson,
          onError: offWhite,
          errorContainer: const Color(0xFFF6DFE0),
          onErrorContainer: const Color(0xFF5A0A0E),
          surface: offWhite,
          onSurface: charcoal,
          onSurfaceVariant: const Color(0xFF525252),
          outline: const Color(0xFF767676),
          outlineVariant: const Color(0xFFC8C8C8),
          surfaceContainerLowest: const Color(0xFFFFFFFF),
          surfaceContainerLow: const Color(0xFFEBEBEB),
          surfaceContainer: const Color(0xFFE3E3E3),
          surfaceContainerHigh: const Color(0xFFDADADA),
          surfaceContainerHighest: const Color(0xFFCFCFCF),
          inverseSurface: charcoal,
          onInverseSurface: offWhite,
          inversePrimary: const Color(0xFFE34249),
        );

    return _buildTheme(colorScheme);
  }

  static ThemeData get darkTheme {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: crimson,
          brightness: Brightness.dark,
        ).copyWith(
          primary: const Color(0xFFE34249),
          onPrimary: offWhite,
          primaryContainer: const Color(0xFF4E1216),
          onPrimaryContainer: offWhite,
          primaryFixed: const Color(0xFF4E1216),
          onPrimaryFixed: offWhite,
          secondary: const Color(0xFFD4D4D4),
          onSecondary: charcoal,
          secondaryContainer: const Color(0xFF2E2E2E),
          onSecondaryContainer: offWhite,
          onSecondaryFixedVariant: const Color(0xFFD4D4D4),
          tertiary: offWhite,
          onTertiary: charcoal,
          tertiaryContainer: const Color(0xFF352B2C),
          onTertiaryContainer: offWhite,
          error: const Color(0xFFDF383F),
          onError: offWhite,
          errorContainer: const Color(0xFF4A1417),
          onErrorContainer: offWhite,
          surface: charcoal,
          onSurface: offWhite,
          onSurfaceVariant: const Color(0xFFB8B8B8),
          outline: const Color(0xFF8A8A8A),
          outlineVariant: const Color(0xFF424242),
          surfaceContainerLowest: const Color(0xFF141414),
          surfaceContainerLow: const Color(0xFF242424),
          surfaceContainer: const Color(0xFF2A2A2A),
          surfaceContainerHigh: const Color(0xFF323232),
          surfaceContainerHighest: const Color(0xFF3C3C3C),
          inverseSurface: offWhite,
          onInverseSurface: charcoal,
          inversePrimary: crimson,
        );

    return _buildTheme(colorScheme);
  }

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    const smoothBuilder = _ExpressivePageTransitionsBuilder();
    final isDark = colorScheme.brightness == Brightness.dark;
    final baseTextTheme = ThemeData(
      brightness: colorScheme.brightness,
      useMaterial3: true,
    ).textTheme;

    // Terapkan font Bitter ke seluruh TextTheme dengan kontras hierarki M3 Expressive.
    final appliedTextTheme = baseTextTheme.apply(fontFamily: fontFamily);
    final textTheme = appliedTextTheme.copyWith(
      displayLarge: appliedTextTheme.displayLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
      ),
      displayMedium: appliedTextTheme.displayMedium?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
      ),
      displaySmall: appliedTextTheme.displaySmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.35,
      ),
      headlineLarge: appliedTextTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
      ),
      headlineMedium: appliedTextTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.35,
      ),
      headlineSmall: appliedTextTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
      titleLarge: appliedTextTheme.titleLarge?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.35,
      ),
      titleMedium: appliedTextTheme.titleMedium?.copyWith(
        fontSize: 16.5,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
      ),
      titleSmall: appliedTextTheme.titleSmall?.copyWith(
        fontSize: 14.5,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.1,
      ),
      bodyLarge: appliedTextTheme.bodyLarge?.copyWith(height: 1.55),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: smoothBuilder,
          TargetPlatform.iOS: smoothBuilder,
          TargetPlatform.windows: smoothBuilder,
          TargetPlatform.macOS: smoothBuilder,
          TargetPlatform.linux: smoothBuilder,
          TargetPlatform.fuchsia: smoothBuilder,
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 2,
        centerTitle: false,
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          color: colorScheme.onSurface,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 3,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          color: colorScheme.onSurface,
          fontSize: 21,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        thickness: 1,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        iconColor: colorScheme.onSurfaceVariant,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerLow,
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          color: colorScheme.onSurfaceVariant,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.55),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: colorScheme.error, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: isDark ? crimson : charcoal,
          foregroundColor: offWhite,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: -0.1,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: colorScheme.outline),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: crimson,
        foregroundColor: offWhite,
        elevation: 3,
        highlightElevation: 6,
        extendedTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontWeight: FontWeight.w700,
          fontSize: 14,
          letterSpacing: -0.1,
        ),
        shape: StadiumBorder(side: BorderSide.none),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        selectedColor: colorScheme.secondaryContainer,
        surfaceTintColor: Colors.transparent,
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
        shape: const StadiumBorder(),
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 12.5,
          color: colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 12.5,
          color: colorScheme.onSecondaryContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 76,
        indicatorColor: colorScheme.primaryContainer,
        indicatorShape: const StadiumBorder(),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return TextStyle(
              fontFamily: fontFamily,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.1,
              color: colorScheme.onSurface,
            );
          }
          return TextStyle(
            fontFamily: fontFamily,
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.1,
            color: colorScheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: colorScheme.primary, size: 24);
          }
          return IconThemeData(color: colorScheme.onSurfaceVariant, size: 24);
        }),
      ),
    );
  }
}

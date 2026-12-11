import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:studylog/main.dart';
import 'package:studylog/motion/motion_widgets.dart';
import 'package:studylog/theme/app_theme.dart';
import 'package:studylog/viewmodels/catatan_view_model.dart';
import 'package:studylog/viewmodels/jadwal_view_model.dart';
import 'package:studylog/viewmodels/kategori_view_model.dart';
import 'package:studylog/widgets/expressive_floating_nav_bar.dart';

import 'fakes.dart';

void main() {
  group('AppTheme Palet & Tipografi Bitter', () {
    test('Light theme memakai #F5F5F5, #1C1C1C dominan, #B8141B aksen dan Bitter di semua teks', () {
      final theme = AppTheme.lightTheme;
      expect(theme.scaffoldBackgroundColor, const Color(0xFFF5F5F5));
      expect(theme.colorScheme.surface, const Color(0xFFF5F5F5));
      expect(theme.colorScheme.onSurface, const Color(0xFF1C1C1C));
      expect(theme.colorScheme.primary, const Color(0xFF1C1C1C));
      expect(theme.colorScheme.primaryContainer, const Color(0xFFE2E2E2));
      expect(theme.colorScheme.tertiary, const Color(0xFFB8141B));
      expect(theme.floatingActionButtonTheme.backgroundColor, const Color(0xFFB8141B));
      expect(
        theme.filledButtonTheme.style?.backgroundColor?.resolve({}),
        const Color(0xFF1C1C1C),
      );

      expect(theme.textTheme.displayLarge?.fontFamily, 'Bitter');
      expect(theme.textTheme.headlineSmall?.fontFamily, 'Bitter');
      expect(theme.textTheme.titleLarge?.fontFamily, 'Bitter');
      expect(theme.textTheme.labelMedium?.fontFamily, 'Bitter');
      expect(theme.textTheme.bodyLarge?.fontFamily, 'Bitter');
      expect(theme.textTheme.bodyMedium?.fontFamily, 'Bitter');
      expect(theme.textTheme.bodySmall?.fontFamily, 'Bitter');
      expect(theme.appBarTheme.titleTextStyle?.fontFamily, 'Bitter');
    });

    test('Dark theme memakai #1C1C1C, #F5F5F5, #B8141B dan Bitter di semua teks', () {
      final theme = AppTheme.darkTheme;
      expect(theme.scaffoldBackgroundColor, const Color(0xFF1C1C1C));
      expect(theme.colorScheme.surface, const Color(0xFF1C1C1C));
      expect(theme.colorScheme.onSurface, const Color(0xFFF5F5F5));
      expect(theme.floatingActionButtonTheme.backgroundColor, const Color(0xFFB8141B));
      expect(theme.floatingActionButtonTheme.foregroundColor, const Color(0xFFF5F5F5));

      expect(theme.textTheme.displayLarge?.fontFamily, 'Bitter');
      expect(theme.textTheme.headlineSmall?.fontFamily, 'Bitter');
      expect(theme.textTheme.titleLarge?.fontFamily, 'Bitter');
      expect(theme.textTheme.labelMedium?.fontFamily, 'Bitter');
      expect(theme.textTheme.bodyLarge?.fontFamily, 'Bitter');
      expect(theme.textTheme.bodyMedium?.fontFamily, 'Bitter');
      expect(theme.textTheme.bodySmall?.fontFamily, 'Bitter');
      expect(theme.appBarTheme.titleTextStyle?.fontFamily, 'Bitter');
    });
  });

  testWidgets(
    'Mode Gelap pada layar sempit 360x800 dp bebas overflow di seluruh 4 tab',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 3.0; // 360x800 logical dp
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      addTearDown(() {
        tester.platformDispatcher.clearPlatformBrightnessTestValue();
        tester.view.reset();
      });

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (_) => JadwalViewModel(
                FakeJadwalRepository(),
                jam: () => DateTime(2026, 10, 28, 20, 45),
                otomatis: false,
              )..muat(),
            ),
            ChangeNotifierProvider(
              create: (_) =>
                  KategoriViewModel(FakeKategoriRepository())..muat(),
            ),
            ChangeNotifierProvider(
              create: (_) =>
                  CatatanViewModel(FakeCatatanRepository())..muatCatatan(),
            ),
          ],
          child: const StudyLogApp(),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold).first);
      expect(
        Theme.of(tester.element(find.byType(Scaffold).first)).brightness,
        Brightness.dark,
      );
      expect(scaffold, isNotNull);
      expect(find.byType(ExpressiveFloatingNavBar), findsOneWidget);
      expect(find.byType(StudyLogLogo), findsOneWidget);
      expect(ExpressiveFloatingNavBar.barHeight, 58);
      expect(find.text('Dashboard'), findsOneWidget);
      expect(find.text('Catatan'), findsOneWidget);
      expect(find.text('Jadwal'), findsOneWidget);
      expect(find.text('Profil'), findsOneWidget);

      // Pindah ke tab Catatan
      await tester.tap(find.text('Catatan'));
      await tester.pumpAndSettle();
      expect(find.text('Catatan Kuliah'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Pindah ke tab Jadwal
      await tester.tap(find.text('Jadwal'));
      await tester.pumpAndSettle();
      expect(find.text('Jadwal Kuliah'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Pindah ke tab Profil
      await tester.tap(find.text('Profil'));
      await tester.pumpAndSettle();
      expect(find.text('Tentang Aplikasi'), findsOneWidget);
      expect(find.byType(StudyLogLogo), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Kembali ke tab Dashboard
      await tester.tap(find.text('Dashboard'));
      await tester.pumpAndSettle();
      expect(find.text('StudyLog'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Mode Reduce Motion (disableAnimations) merender StudyLogApp dan pindah tab tanpa error',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: MultiProvider(
            providers: [
              ChangeNotifierProvider(
                create: (_) => JadwalViewModel(
                  FakeJadwalRepository(),
                  jam: () => DateTime(2026, 10, 28, 20, 45),
                  otomatis: false,
                )..muat(),
              ),
              ChangeNotifierProvider(
                create: (_) =>
                    KategoriViewModel(FakeKategoriRepository())..muat(),
              ),
              ChangeNotifierProvider(
                create: (_) =>
                    CatatanViewModel(FakeCatatanRepository())..muatCatatan(),
              ),
            ],
            child: const StudyLogApp(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(StudyLogLogo), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Catatan'));
      await tester.pumpAndSettle();
      expect(find.text('Catatan Kuliah'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Profil'));
      await tester.pumpAndSettle();
      expect(find.text('Tentang Aplikasi'), findsOneWidget);
      expect(find.byType(StudyLogLogo), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

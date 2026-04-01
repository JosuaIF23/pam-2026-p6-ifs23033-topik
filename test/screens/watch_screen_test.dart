import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pam_2026_p6_ifs23033_topik/core/theme/app_theme.dart';
import 'package:pam_2026_p6_ifs23033_topik/core/theme/theme_notifier.dart';
import 'package:pam_2026_p6_ifs23033_topik/data/dummy_data.dart';
import 'package:pam_2026_p6_ifs23033_topik/features/watches/watch_screen.dart';

Widget buildWatchesTest() {
  final notifier = ThemeNotifier(initial: ThemeMode.light);
  final router = GoRouter(routes: [
    GoRoute(path: '/', builder: (_, _) => const WatchScreen()),
    GoRoute(path: '/watches/:name', builder: (_, _) => const SizedBox()),
  ]);

  return ThemeProvider(
    notifier: notifier,
    child: MaterialApp.router(
      theme: AppTheme.lightTheme,
      routerConfig: router,
    ),
  );
}

void main() {
  group('WatchScreen', () {
    testWidgets('merender tanpa error', (tester) async {
      await tester.pumpWidget(buildWatchesTest());
      await tester.pumpAndSettle();

      expect(find.byType(WatchScreen), findsOneWidget);
    });

    testWidgets('menampilkan judul "Watches Collection" di AppBar', (tester) async {
      await tester.pumpWidget(buildWatchesTest());
      await tester.pumpAndSettle();

      expect(find.text('Watches Collection'), findsOneWidget);
    });

    testWidgets('menampilkan tombol search di AppBar', (tester) async {
      await tester.pumpWidget(buildWatchesTest());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.search), findsOneWidget);
    });

    testWidgets('menampilkan semua jam tangan dari DummyData', (tester) async {
      await tester.pumpWidget(buildWatchesTest());
      await tester.pumpAndSettle();

      final watches = DummyData.getWatchesData();
      // Cek nama jam tangan pertama tampil
      expect(find.text(watches.first.nama), findsOneWidget);
    });

    testWidgets('menampilkan list jam tangan menggunakan ListView', (tester) async {
      await tester.pumpWidget(buildWatchesTest());
      await tester.pumpAndSettle();

      expect(find.byType(ListView), findsOneWidget);
    });

    testWidgets('fungsi search memfilter jam tangan berdasarkan nama',
            (tester) async {
          await tester.pumpWidget(buildWatchesTest());
          await tester.pumpAndSettle();

          // Buka search
          await tester.tap(find.byIcon(Icons.search));
          await tester.pumpAndSettle();

          // Ketik query
          await tester.enterText(find.byType(TextField), 'Casio MTP');
          await tester.pumpAndSettle();

          // Hanya Casio MTP yang tampil
          expect(
            find.descendant(
              of: find.byType(ListView),
              matching: find.text('Casio MTP'),
            ),
            findsOneWidget,
          );
          expect(find.text('G-Shock Dagent'), findsNothing);
        });

    testWidgets('menampilkan pesan saat tidak ada hasil pencarian',
            (tester) async {
          await tester.pumpWidget(buildWatchesTest());
          await tester.pumpAndSettle();

          await tester.tap(find.byIcon(Icons.search));
          await tester.pumpAndSettle();

          // Query yang tidak ada hasilnya
          await tester.enterText(find.byType(TextField), 'xyzabc123');
          await tester.pumpAndSettle();

          expect(find.text('Jam tangan tidak ditemukan!'), findsOneWidget);
        });

    testWidgets('menutup search mereset daftar jam tangan', (tester) async {
      await tester.pumpWidget(buildWatchesTest());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.search));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Casio MTP');
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();

      // Scroll ke bawah sampai data terakhir
      await tester.scrollUntilVisible(
        find.text(DummyData.getWatchesData().last.nama),
        500,
      );

      // Pastikan data terakhir tampil
      expect(
        find.text(DummyData.getWatchesData().last.nama),
        findsOneWidget,
      );
    });
  });
}
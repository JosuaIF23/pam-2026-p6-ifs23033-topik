import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pam_2026_p6_ifs23033_topik/core/theme/app_theme.dart';
import 'package:pam_2026_p6_ifs23033_topik/core/theme/theme_notifier.dart';
import 'package:pam_2026_p6_ifs23033_topik/features/profile/profile_screen.dart';

Widget buildProfileTest() {
  final notifier = ThemeNotifier(initial: ThemeMode.light);
  final router = GoRouter(routes: [
    GoRoute(path: '/', builder: (_, __) => const ProfileScreen()),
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
  group('ProfileScreen', () {
    testWidgets('merender tanpa error', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.byType(ProfileScreen), findsOneWidget);
    });

    testWidgets('menampilkan judul "Profile" di AppBar', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.text('Profile'), findsOneWidget);
    });

    testWidgets('menampilkan foto profil (CircleAvatar)', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.byType(CircleAvatar), findsOneWidget);
    });

    testWidgets('menampilkan nama pengguna Josua Silalahi', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.text('Josua Silalahi'), findsOneWidget);
    });

    testWidgets('menampilkan NIM 11S23033', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.text('11S23033'), findsOneWidget);
    });

    testWidgets('menampilkan kartu "Tentang Saya"', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.text('Tentang Saya'), findsOneWidget);
    });

    testWidgets('menampilkan teks bio yang lengkap', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      // Cek bio baru yang panjang
      expect(
          find.text(
              'Sebagai seorang AI and Developer Enthusiast, saya memiliki minat besar dalam mengeksplorasi kecerdasan buatan, arsitektur sistem, dan teknologi modern. Saya selalu bersemangat belajar hal baru untuk menciptakan solusi teknologi yang cerdas.'),
          findsOneWidget);
    });

    testWidgets('halaman dapat di-scroll', (tester) async {
      await tester.pumpWidget(buildProfileTest());
      await tester.pumpAndSettle();

      expect(find.byType(SingleChildScrollView), findsOneWidget);
    });
  });
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'cubit/theme_cubit.dart';
import 'pages/profil_page.dart';

void main() => runApp(
      BlocProvider(create: (_) => ThemeCubit(), child: const MyApp()),
    );

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _mode = ThemeMode.light; // mode terang/gelap diatur dengan setState

  ThemeData _theme(Brightness b, Color seed) {
    final dark = b == Brightness.dark;
    final base = ThemeData(brightness: b);
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: b),
      scaffoldBackgroundColor: dark ? const Color(0xFF0F0F1A) : const Color(0xFFF6F5FF),
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Warna dasar tema diatur oleh ThemeCubit
    return BlocBuilder<ThemeCubit, Color>(
      builder: (context, seed) => MaterialApp(
        title: 'Profil Mahasiswa',
        debugShowCheckedModeBanner: false,
        theme: _theme(Brightness.light, seed),
        darkTheme: _theme(Brightness.dark, seed),
        themeMode: _mode,
        home: ProfilPage(
          isDark: _mode == ThemeMode.dark,
          onToggleTheme: () => setState(
              () => _mode = _mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light),
        ),
      ),
    );
  }
}

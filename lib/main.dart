import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tugas_sesi_3/providers/cart_provider.dart';
import 'package:tugas_sesi_3/providers/theme_provider.dart';
import 'package:tugas_sesi_3/screens/catalog_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const NusaBookstoreApp(),
    ),
  );
}

class NusaBookstoreApp extends StatelessWidget {
  const NusaBookstoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeMode currentThemeMode =
        context.watch<ThemeProvider>().themeMode;

    // Light Theme: warna tersaturasi tanpa putih/hitam murni
    const Color primaryTeal = Color(0xFF00897B);
    final ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryTeal,
        brightness: Brightness.light,
        surface: const Color(0xFFFAFDFC),
        onSurface: const Color(0xFF162624),
      ),
      scaffoldBackgroundColor: const Color(0xFFF2F6F5),
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryTeal,
        foregroundColor: Color(0xFFF7FBFA),
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFFFAFDFC),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryTeal,
          foregroundColor: const Color(0xFFF7FBFA),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );

    // Dark Theme: slate gelap nyaman di mata tanpa hitam/putih murni
    final ThemeData darkTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF2DD4BF),
        brightness: Brightness.dark,
        surface: const Color(0xFF1A242D),
        onSurface: const Color(0xFFEAF2F1),
      ),
      scaffoldBackgroundColor: const Color(0xFF111820),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF18242F),
        foregroundColor: Color(0xFFEAF2F1),
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF1A242D),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF14B8A6),
          foregroundColor: const Color(0xFF0E1B1A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NusaBookstore - PPM Sesi 3',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: currentThemeMode,
      home: const BookCatalogScreen(),
    );
  }
}

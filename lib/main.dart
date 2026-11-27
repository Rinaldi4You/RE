import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  runApp(const RedMartApp());
}

/// Root Widget aplikasi RedMart
class RedMartApp extends StatelessWidget {
  const RedMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RedMart',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,

        // Background utama aplikasi
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),

        // Warna aplikasi
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD32F2F),
          primary: const Color(0xFFD32F2F),
          secondary: const Color(0xFFB71C1C),
          surface: Colors.white,
        ),

        // AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF212121),
          elevation: 0,
          centerTitle: true,
        ),

        // Card Theme Flutter versi baru
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 4,
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(16),
            ),
          ),
        ),

        // Text default
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            color: Color(0xFF212121),
          ),
          bodyMedium: TextStyle(
            color: Color(0xFF424242),
          ),
        ),
      ),

      home: const HomeScreen(),
    );
  }
}
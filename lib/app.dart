import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'views/home/home_view.dart';
import 'controllers/theme_controller.dart';

class App extends StatelessWidget {
  final ThemeController themeController;
  
  const App({super.key, required this.themeController});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeController.themeModeNotifier,
      builder: (context, currentThemeMode, child) {
        return MaterialApp(
          title: 'FuelCalc',
          debugShowCheckedModeBanner: false,
          themeMode: currentThemeMode,
          
          // MODO CLARO
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFE65100),
              brightness: Brightness.light,
            ),
            textTheme: GoogleFonts.interTextTheme(
              ThemeData(brightness: Brightness.light).textTheme,
            ),
            useMaterial3: true,
          ),

          // MODO ESCURO
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFE65100),
              brightness: Brightness.dark,
            ),
            textTheme: GoogleFonts.interTextTheme(
              ThemeData(brightness: Brightness.dark).textTheme,
            ),
            useMaterial3: true,
          ),
          
          // Injetando controle na View via construtor principal
          home: HomeView(themeController: themeController),
        );
      },
    );
  }
}

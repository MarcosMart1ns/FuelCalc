import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app.dart';
import 'controllers/theme_controller.dart';

void main() async {
  // Necessario para plugins assincronos antes do runApp
  WidgetsFlutterBinding.ensureInitialized();
  
  // Buscar instancia sincronizada do storage persistente
  final prefs = await SharedPreferences.getInstance();
  final themeController = ThemeController(prefs);

  runApp(App(themeController: themeController));
}

import 'package:flutter/material.dart';

import 'core/di/dependency_injection.dart';
import 'core/theme.dart';
import 'features/onboarding/onboarding_page.dart';

/// Punto de entrada de la aplicación **Easy Recipe**.
///
/// Inicializa las dependencias con `get_it` mediante [setupDependencies] antes
/// de montar el árbol de widgets con [MainApp].
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const MainApp());
}

/// Widget raíz que configura [MaterialApp], los temas Material 3 de alto
/// contraste y la pantalla inicial ([OnboardingPage]).
class MainApp extends StatelessWidget {
  /// Crea la instancia raíz de la aplicación.
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Easy Recipe',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightHighContrast(),
      darkTheme: AppTheme.darkHighContrast(),
      home: const OnboardingPage(),
    );
  }
}

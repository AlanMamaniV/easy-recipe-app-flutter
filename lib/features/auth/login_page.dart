import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/app_session.dart';
import '../main/main_page.dart';

/// Pantalla simple de inicio de sesión (solo presentación).
///
/// Consume directamente `POST /api/users/login` para obtener el token JWT y
/// guardarlo en [AppSession.token] antes de navegar hacia [MainPage].
class LoginPage extends StatefulWidget {
  /// Crea la pantalla de inicio de sesión.
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // CAMBIAR SEGÚN API: Si tienes un usuario de prueba distinto, cámbialo aquí o déjalo vacío.
  final _emailController = TextEditingController(text: 'string');
  final _passwordController = TextEditingController(text: 'string');
  bool _isLoading = false;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// Envía el correo y contraseña a `POST /api/users/login` y navega a [MainPage].
  Future<void> _login() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // CAMBIAR SEGÚN API: Ajusta la ruta del endpoint de login (ej. /api/auth/login)
      // y los nombres de los campos en el body (ej. 'username' en vez de 'email').
      // Si tu nueva API NO tiene login, borra este http.post y navega directo a MainPage.
      final response = await http.post(
        Uri.parse('${AppSession.baseUrl}/api/users/login'),
        headers: const {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': _emailController.text.trim(),
          'password': _passwordController.text,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        // CAMBIAR SEGÚN API: Verifica si el token viene como 'token', 'accessToken' o 'jwt'.
        AppSession.token = data['token'] as String?;
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(builder: (_) => const MainPage()),
        );
      } else {
        setState(() => _error = 'Credenciales incorrectas.');
      }
    } catch (_) {
      setState(() => _error = 'Error de conexión con el servidor.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Iniciar sesión')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            const Icon(Icons.restaurant_menu, size: 64),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Correo'),
            ),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Contraseña'),
            ),
            if (_error != null)
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            FilledButton(
              onPressed: _isLoading ? null : _login,
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Ingresar'),
            ),
          ],
        ),
      ),
    );
  }
}

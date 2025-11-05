import 'package:flutter/material.dart';
import 'package:report_app/screens/feed_screen.dart';
import 'package:report_app/screens/sign_in.dart';
import 'package:report_app/widgets/custom_button.dart';
import 'package:report_app/screens/sign_up.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Logo o icono (opcional)
              const Icon(Icons.assignment, size: 80, color: Colors.blue),
              const SizedBox(height: 40),

              // Texto de bienvenida
              const Text(
                'Bienvenido a la app',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              // Subtítulo
              const Text(
                'Gestiona tus reportes de manera fácil y rápida',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 60),

              // Botón de Registrarse
              CustomButton(
                texto: "Registrarse",
                onPressed: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          const FeedScreen(),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                            final tween = Tween(
                              begin: const Offset(1, 0),
                              end: Offset.zero,
                            );
                            final curvedAnimation = CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeInOut,
                            );

                            return SlideTransition(
                              position: tween.animate(curvedAnimation),
                              child: child,
                            );
                          },
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              // Botón de Login
              CustomButton(
                texto: "Iniciar Sesión",
                onPressed: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          const SignIn(),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                            final tween = Tween(
                              begin: const Offset(1, 0),
                              end: Offset.zero,
                            );
                            final curvedAnimation = CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeInOut,
                            );

                            return SlideTransition(
                              position: tween.animate(curvedAnimation),
                              child: child,
                            );
                          },
                    ),
                  );
                },
              ),
              const SizedBox(height: 40),

              // Texto adicional (opcional)
              TextButton(
                onPressed: () {
                  // Acción para "¿Olvidaste tu contraseña?"
                },
                child: const Text(
                  '¿Necesitas ayuda?',
                  style: TextStyle(color: Colors.blue, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

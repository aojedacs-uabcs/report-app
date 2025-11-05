import 'package:flutter/widgets.dart';
import 'package:report_app/widgets/custom_button.dart';
import 'package:report_app/widgets/custom_input.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFFFFFF), // Fondo blanco
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Botón de regreso simple
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      child: const Text(
                        '← Regresar',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF2196F3), // Azul
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              
              // Título principal
              const Text(
                'Iniciar Sesión',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF212121), // Negro 87%
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              
              const Text(
                'Bienvenido de vuelta',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF757575), // Gris
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 60),
              
              // Formulario de login
              CustomInput(
                text: "ejemplo@correo.com",
                label: "Correo electrónico",
                controller: emailCtrl,
              ),
              const SizedBox(height: 20),
              
              CustomInput(
                text: "Ingresa tu contraseña",
                label: "Contraseña",
                controller: passwordCtrl,
                isPassword: true,
              ),
              const SizedBox(height: 12),
              
              // Link "¿Olvidaste tu contraseña?"
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      _showMessage(context, 'Funcionalidad próximamente', false);
                    },
                    child: const Text(
                      '¿Olvidaste tu contraseña?',
                      style: TextStyle(
                        color: Color(0xFF2196F3), // Azul
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              
              // Botón principal de login
              CustomButton(
                texto: "Iniciar Sesión",
                onPressed: () {
                  if (_validateLogin()) {
                    _showMessage(context, 'Iniciando sesión...', true);
                    // Aquí puedes implementar la lógica de autenticación
                    Future.delayed(const Duration(seconds: 1), () {
                      Navigator.pop(context);
                      // Navegar a la pantalla principal de la app
                    });
                  } else {
                    _showMessage(context, 'Por favor, completa todos los campos', false);
                  }
                },
              ),
              const SizedBox(height: 16),
              
              // Botón secundario
              CustomButton(
                texto: "Cancelar",
                colorFondo: const Color(0xFFE0E0E0), // Gris claro
                colorTexto: const Color(0xFF212121), // Negro
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(height: 40),
              
              // Divisor
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      color: const Color(0xFFE0E0E0),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'o',
                      style: TextStyle(
                        color: Color(0xFF757575),
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 1,
                      color: const Color(0xFFE0E0E0),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Texto para registro
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    '¿No tienes cuenta? ',
                    style: TextStyle(
                      color: Color(0xFF757575), // Gris
                      fontSize: 14,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      // Aquí regresarás al welcome para que puedan ir a registro
                    },
                    child: const Text(
                      'Regístrate',
                      style: TextStyle(
                        color: Color(0xFF2196F3), // Azul
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  // Validación simple para login
  bool _validateLogin() {
    if (emailCtrl.text.isEmpty || passwordCtrl.text.isEmpty) {
      return false;
    }
    
    // Validación básica de email
    if (!emailCtrl.text.contains('@')) {
      return false;
    }
    
    return true;
  }
  
  // Función simple para mostrar mensajes
  void _showMessage(BuildContext context, String message, bool isSuccess) {
    print(isSuccess ? '✅ $message' : '❌ $message');
  }
}

import 'package:flutter/widgets.dart';
import 'package:report_app/widgets/custom_button.dart';
import 'package:report_app/widgets/custom_input.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController mailCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  final TextEditingController confirmPasswordCtrl = TextEditingController();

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
              const SizedBox(height: 20),
              
              // Título principal
              const Text(
                'Crear Cuenta',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF212121), // Negro 87%
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              
              const Text(
                'Únete a nosotros y crea tu cuenta',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF757575), // Gris
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              
              // Formulario
              CustomInput(
                text: "Ingresa tu nombre completo",
                label: "Nombre completo",
                controller: nameCtrl,
              ),
              const SizedBox(height: 16),
              
              CustomInput(
                text: "ejemplo@correo.com",
                label: "Correo electrónico",
                controller: mailCtrl,
              ),
              const SizedBox(height: 16),
              
              CustomInput(
                text: "1234567890",
                label: "Número de teléfono",
                controller: phoneCtrl,
              ),
              const SizedBox(height: 16),
              
              CustomInput(
                text: "Mínimo 8 caracteres",
                label: "Contraseña",
                controller: passwordCtrl,
                isPassword: true,
              ),
              const SizedBox(height: 16),
              
              CustomInput(
                text: "Confirma tu contraseña",
                label: "Confirmar contraseña",
                controller: confirmPasswordCtrl,
                isPassword: true,
              ),
              const SizedBox(height: 32),
              
              // Botón principal
              CustomButton(
                texto: "Crear Cuenta",
                onPressed: () {
                  // Validación básica
                  if (_validateForm()) {
                    // Simular registro exitoso
                    _showMessage(context, 'Cuenta creada exitosamente', true);
                    // Regresar a la pantalla de bienvenida después de un breve delay
                    Future.delayed(const Duration(seconds: 1), () {
                      Navigator.pop(context);
                    });
                  } else {
                    _showMessage(context, 'Por favor, completa todos los campos correctamente', false);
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
              const SizedBox(height: 24),
              
              // Texto adicional
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    '¿Ya tienes cuenta? ',
                    style: TextStyle(
                      color: Color(0xFF757575), // Gris
                      fontSize: 14,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      // Aquí puedes navegar al login si lo tienes
                    },
                    child: const Text(
                      'Inicia sesión',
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
  
  // Función simple para mostrar mensajes sin usar Material
  void _showMessage(BuildContext context, String message, bool isSuccess) {
    // Aquí puedes implementar tu propio sistema de notificaciones
    // Por simplicidad, solo imprimimos en consola
    print(isSuccess ? '✅ $message' : '❌ $message');
  }
  
  bool _validateForm() {
    if (nameCtrl.text.isEmpty ||
        mailCtrl.text.isEmpty ||
        phoneCtrl.text.isEmpty ||
        passwordCtrl.text.isEmpty ||
        confirmPasswordCtrl.text.isEmpty) {
      return false;
    }
    
    if (passwordCtrl.text != confirmPasswordCtrl.text) {
      return false;
    }
    
    if (passwordCtrl.text.length < 8) {
      return false;
    }
    
    return true;
  }
}

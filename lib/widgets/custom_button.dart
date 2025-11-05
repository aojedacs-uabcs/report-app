import 'package:flutter/widgets.dart';

class  CustomButton extends StatelessWidget {
  final String texto;
  final VoidCallback? onPressed;
  final Color? colorFondo;
  final Color? colorTexto;

  const CustomButton({
    super.key,
    required this.texto,
    this.onPressed,
    this.colorFondo = const Color.fromARGB(255, 50, 156, 255),
    this.colorTexto = const Color(0xFFFFFFFF),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: colorFondo,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF000000).withOpacity(0.2),
              offset: const Offset(0, 4),
              blurRadius: 8,
            ),
          ],
        ),
        child: Center(
          child: Text(
            texto,
            style: TextStyle(
              color: colorTexto,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

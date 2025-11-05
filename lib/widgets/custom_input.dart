import 'package:flutter/widgets.dart';

class CustomInput extends StatelessWidget {
  final String text;
  final String label;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType keyboardType;

  const CustomInput({
    super.key,
    required this.text,
    required this.label,
    required this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 4),
          child: Text(
            label,
            style: const TextStyle(
                fontSize: 14,
                decoration: TextDecoration.none,
                fontWeight: FontWeight.w500,
                color: Color(0xff212121)),

          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
              color: const Color(0xFFF0F0F0),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFEFEFE),
                  offset: const Offset(0,1),
                  blurRadius: 4,
                )
              ]),
          child: EditableText(
            controller: controller,
            focusNode: FocusNode(),
            style: const TextStyle(fontSize: 16, color: Color(0xff000000)),
            cursorColor: const Color(0xff212121),
            backgroundCursorColor: const Color(0xff212121),
            keyboardType: keyboardType,
            obscureText: isPassword,
            maxLines: 1,
          ),
        )
      ],
    );
  }
}

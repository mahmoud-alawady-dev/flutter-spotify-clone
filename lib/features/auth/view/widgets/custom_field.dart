import 'package:flutter/material.dart';

class CustomField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final bool obsecureText;
  const CustomField({
    required this.hint,
    required this.controller,
    this.obsecureText = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(hintText: hint),
      obscureText: obsecureText,
      validator: (value) {
        if (value!.trim().isEmpty) {
          return '$hint is missing!';
        } else {
          return null;
        }
      },
    );
  }
}

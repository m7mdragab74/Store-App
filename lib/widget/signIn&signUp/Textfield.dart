// ignore: must_be_immutable
import 'package:flutter/material.dart';

class Textfield extends StatelessWidget {
  String title;
  bool obscureText;
  String? obscuringchar;
  Widget? suffix;
  TextEditingController? controller;
  void Function(String value)? onChanged;
  String? Function(String?)? validator;

  Textfield(
      {super.key,
      required this.title,
      required this.obscureText,
      this.obscuringchar,
      this.suffix,
      this.controller,
      this.onChanged,
      this.validator});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        child: TextFormField(
          onChanged: onChanged,
          autovalidateMode: AutovalidateMode.always,
          validator: validator,
          controller: controller,
          style: const TextStyle(color: Colors.white),
          cursorColor: Colors.grey,
          obscureText: obscureText,
          obscuringCharacter: obscuringchar ?? "*",
          decoration: InputDecoration(
            suffix: suffix,
            label: Text(
              title,
              style: const TextStyle(color: Colors.grey, fontSize: 18),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(35),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: const Color(0xFF2f3d4e).withValues(alpha: .5),
          ),
        ),
      ),
    );
  }
}

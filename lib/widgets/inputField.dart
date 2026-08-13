// ignore_for_file: file_names

import 'package:flutter/material.dart';

class InputField extends StatefulWidget {
  final IconData prefixIcon;
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const InputField({
    super.key,
    required this.prefixIcon,
    required this.hintText,
    required this.controller,
    this.validator,
  });

  @override
  State<InputField> createState() => _InputField();
}

class _InputField extends State<InputField> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChange);
  }

  void _onTextChange() {
    setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textAlignVertical: TextAlignVertical.center,
      controller: widget.controller,
      validator: widget.validator,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: Colors.grey, width: 0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: Colors.red, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: Colors.teal, width: 1),
        ),
        // isDense: true,
        errorStyle: const TextStyle(height: 1.7, fontSize: 14),
        prefixIcon: widget.controller.text.isEmpty
            ? Icon(widget.prefixIcon)
            : null,
        hintText: widget.hintText,
        hintStyle: TextStyle(color: Colors.black, fontSize: 14),
      ),
    );
  }
}

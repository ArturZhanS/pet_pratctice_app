// ignore_for_file: file_names

import 'package:flutter/material.dart';

class Buttoncontinue extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const Buttoncontinue({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  State<Buttoncontinue> createState() => _Buttoncontinue();
}

class _Buttoncontinue extends State<Buttoncontinue> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 0,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(24),
        ),
      ),
      onPressed: () {
        widget.onPressed();
      },
      child: Text(widget.text, style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}

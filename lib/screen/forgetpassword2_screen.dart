import 'package:flutter/material.dart';

class Forgetpassword2Screen extends StatefulWidget {
  const Forgetpassword2Screen({super.key});

  @override
  State<Forgetpassword2Screen> createState() => _Forgetpassword2Screen();
}

class _Forgetpassword2Screen extends State<Forgetpassword2Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      body: _buildUI2(context),
    );
  }

  Widget _buildUI2(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFFE0B2), Color(0xFFFFF3E0)],
          begin: AlignmentGeometry.topRight,
          end: AlignmentGeometry.center,
        ),
      ),
    );
  }
}

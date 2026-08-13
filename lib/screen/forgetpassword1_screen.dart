import 'package:flutter/material.dart';
import 'package:practice_app/screen/forgetpassword2_screen.dart';
import 'package:practice_app/widgets/buttonContinue.dart';
import 'package:practice_app/widgets/forgetText.dart';
import 'package:practice_app/widgets/inputField.dart';

class Forgetpassword1Screen extends StatefulWidget {
  const Forgetpassword1Screen({super.key});

  @override
  State<Forgetpassword1Screen> createState() => _Forgetpassword1ScreenState();
}

class _Forgetpassword1ScreenState extends State<Forgetpassword1Screen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      body: _buildUI(context),
    );
  }

  Widget _buildUI(BuildContext context) {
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
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [_header(context), _topBody(context)],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: CircleAvatar(
        radius: 20,
        backgroundColor: Colors.white,
        child: Icon(Icons.arrow_back_rounded, color: Colors.black),
      ),
    );
  }

  Widget _topBody(BuildContext context) {
    return Expanded(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Center(
              child: Padding(
                padding: EdgeInsetsGeometry.fromLTRB(0, 20, 0, 22),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(child: _forgetText(context)),
                        const SizedBox(height: 30),
                        _emailInput(context),
                        const SizedBox(height: 30),
                        _buttonContinue(context),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _forgetText(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: ForgetText(
                  text: "Forget password",
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  fontFamily: "Nunito",
                ),
              ),
              Image.asset('assets/images/paw-icon.png', width: 40, height: 40),
            ],
          ),
          SizedBox(height: 6),
          ForgetText(
            text: "Select which methods you'd like to reset.",
            color: Colors.grey.shade700,
            fontWeight: FontWeight.normal,
            fontSize: 13,
            fontFamily: "",
          ),
        ],
      ),
    );
  }

  Widget _emailInput(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ForgetText(
            text: "Email Address",
            color: Colors.black,
            fontWeight: FontWeight.normal,
            fontSize: 13,
            fontFamily: "",
          ),
          const SizedBox(height: 7),
          InputField(
            prefixIcon: Icons.email_outlined,
            hintText: "Email ID",
            controller: emailController,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your email';
              }
              final emailRegex = RegExp(r'^[\w.+-]+@gmail\.com$');
              if (!emailRegex.hasMatch(value.trim())) {
                return 'Please enter a valid gmail address';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buttonContinue(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Buttoncontinue(
        text: "Continue",
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Forgetpassword2Screen(),
              ),
            );
          }
        },
      ),
    );
  }
}

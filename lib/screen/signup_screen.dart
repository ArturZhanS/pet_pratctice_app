import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      border: InputBorder.none,
      hintText: hint,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      prefixIcon: Icon(icon, size: 20),
      suffixIcon: suffixIcon,
    );
  }

  BoxDecoration get _fieldBox => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.grey.shade400, width: 0.8),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.center,
            colors: [Color(0xFFFFE0B2), Color(0xFFFFF3E0)],
          ),
        ),
        child: SafeArea(
          // Back-кнопка всегда прижата к верху, отдельно от скроллящегося контента
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.arrow_back_rounded, color: Colors.black),
                  ),
                ),
              ),

              // Весь остальной контент — в защищённой от overflow зоне
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                      child: ConstrainedBox(
                        // требуем минимум всю доступную высоту,
                        // но не запрещаем вырасти больше на маленьких экранах
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight - 20 - 24,
                        ),
                        child: IntrinsicHeight(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Center(
                                child: Column(
                                  children: [
                                    Container(
                                      width: 80,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: Colors.teal[800],
                                      ),
                                      child: const Icon(
                                        Icons.pets,
                                        color: Colors.white,
                                        size: 30,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    const Text(
                                      'Pets loving families',
                                      style: TextStyle(
                                        fontSize: 26,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 8),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                      ),
                                      child: Text(
                                        'Create your account to explore adoptable pets, save your favorites, and connect directly with trusted shelters.',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 14,
                                          height: 1.4,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // гибкий отступ: сам сожмётся на маленьком
                              // экране вместо overflow, растянется на большом
                              const Flexible(
                                flex: 2,
                                child: SizedBox(height: 24),
                              ),

                              Container(
                                height: 48,
                                decoration: _fieldBox,
                                child: TextField(
                                  controller: emailController,
                                  textAlignVertical: TextAlignVertical.center,
                                  decoration: _fieldDecoration(
                                    hint: 'Enter your gmail',
                                    icon: Icons.email_outlined,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),

                              Container(
                                height: 48,
                                decoration: _fieldBox,
                                child: TextField(
                                  obscureText: _obscurePassword,
                                  controller: passwordController,
                                  textAlignVertical: TextAlignVertical.center,
                                  decoration: _fieldDecoration(
                                    hint: 'Password',
                                    icon: Icons.lock_outlined,
                                    suffixIcon: IconButton(
                                      onPressed: () => setState(
                                        () => _obscurePassword =
                                            !_obscurePassword,
                                      ),
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                        size: 20,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),

                              Container(
                                height: 48,
                                decoration: _fieldBox,
                                child: TextField(
                                  obscureText: _obscureConfirmPassword,
                                  controller: confirmPasswordController,
                                  textAlignVertical: TextAlignVertical.center,
                                  decoration: _fieldDecoration(
                                    hint: 'Confirm Password',
                                    icon: Icons.lock_outlined,
                                    suffixIcon: IconButton(
                                      onPressed: () => setState(
                                        () => _obscureConfirmPassword =
                                            !_obscureConfirmPassword,
                                      ),
                                      icon: Icon(
                                        _obscureConfirmPassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                        size: 20,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              const Flexible(
                                flex: 1,
                                child: SizedBox(height: 20),
                              ),

                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.teal,
                                  foregroundColor: Colors.white,
                                  minimumSize: const Size(double.infinity, 50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                child: const Text(
                                  'Sign Up',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),

                              const Flexible(
                                flex: 1,
                                child: SizedBox(height: 20),
                              ),

                              Row(
                                children: [
                                  Expanded(
                                    child: Divider(
                                      color: Colors.grey.shade400,
                                      thickness: 0.7,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Text(
                                      'or',
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color: Colors.grey.shade400,
                                      thickness: 0.7,
                                    ),
                                  ),
                                ],
                              ),

                              const Flexible(
                                flex: 1,
                                child: SizedBox(height: 20),
                              ),

                              _SocialButton(
                                assetPath: 'assets/icons/google.png',
                                label: 'Log in with Google',
                                onPressed: () {},
                              ),
                              const SizedBox(height: 10),
                              _SocialButton(
                                assetPath: 'assets/icons/apple-logo.png',
                                label: 'Log in with Apple',
                                onPressed: () {},
                              ),

                              const Flexible(
                                flex: 2,
                                child: SizedBox(height: 24),
                              ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Already have an account?",
                                    style: TextStyle(
                                      color: Colors.grey.shade700,
                                      fontSize: 15,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                      ),
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: const Text(
                                      'Login',
                                      style: TextStyle(
                                        color: Colors.teal,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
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
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Кнопка соцвхода вынесена отдельным виджетом, чтобы не дублировать
/// один и тот же стиль дважды в build().
class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.assetPath,
    required this.label,
    required this.onPressed,
  });

  final String assetPath;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        side: BorderSide(width: 1, color: Colors.grey.shade300),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(assetPath, width: 22, height: 22),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(color: Colors.black, fontSize: 15),
          ),
        ],
      ),
    );
  }
}

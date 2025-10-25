import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../routing/routes.dart';
import '../../../core/localization/applocalization.dart';
import '../../../core/themes/dimens.dart';
import '../view_models/singup_view_model.dart';
import '../../../custom_app_bar/widgets/custom_app_bar.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key, required this.viewModel});

  final SignupViewModel viewModel;

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _repeatPassword = TextEditingController();
  final TextEditingController _userName = TextEditingController();
  final TextEditingController _about = TextEditingController();



  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: CustomAppBar(title: widget.viewModel.title),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width > 600 ? width * 0.3 :50,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "REGISTRATION",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              _buildRoundedTextField(
                controller: _email,
                hint: "Email",
                obscure: false,
              ),
              const SizedBox(height: 12),

              _buildRoundedTextField(
                controller: _password,
                hint: "Password",
                obscure: true,
              ),
              const SizedBox(height: 12),

              _buildRoundedTextField(
                controller: _repeatPassword,
                hint: "Password",
                obscure: true,
              ),
              const SizedBox(height: 12),

              _buildRoundedTextField(
                controller: _userName,
                hint: "Username",
                obscure: false,
              ),
              const SizedBox(height: 12),

              _buildRoundedTextField(
                controller: _about,
                hint: "About myself",
                obscure: false,
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {

                    ScaffoldMessenger.of(context).hideCurrentSnackBar();

                    final email = _email.text.trim();
                    final password = _password.text.trim();
                    final repeatPassword = _repeatPassword.text.trim();
                    final userName = _userName.text.trim();


                    if (email.isEmpty) {
                      _showErrorSnackBar("Email is not entered");
                      return;
                    }
                    final bool emailValid = RegExp(
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]")
                        .hasMatch(email);

                    if (!(email.endsWith('@gmail.com') || email.endsWith('@lpnu.ua'))) {
                      _showErrorSnackBar(
                          "Registration is only allowed for @gmail.com and @lpnu.ua domains.");
                      return;
                    }

                    if (userName.isEmpty) {
                      _showErrorSnackBar("Please enter a username");
                      return;
                    }

                    if (password.isEmpty) {
                      _showErrorSnackBar("Please enter a password");
                      return;
                    }


                    if (password.length < 7) {
                      _showErrorSnackBar(
                          "Password must be at least 8 characters long");
                      return;
                    }
                    final bool hasLetter =
                    RegExp(r'[a-zA-Z]').hasMatch(password);
                    final bool hasDigit = RegExp(r'[0-9]').hasMatch(password);

                    if (!hasLetter || !hasDigit) {
                      _showErrorSnackBar(
                          "Password must contain both letters and numbers");
                      return;
                    }

                    final bool hasForbiddenChars =
                    RegExp(r'[^a-zA-Z0-9]').hasMatch(password);

                    if (hasForbiddenChars) {
                      _showErrorSnackBar(
                          "Password contains invalid characters. Only letters and numbers are allowed.");
                      return;
                    }

                    if (repeatPassword.isEmpty) {
                      _showErrorSnackBar("Please repeat your password");
                      return;
                    }

                    if (password != repeatPassword) {
                      _showErrorSnackBar("Passwords do not match");
                      return;
                    }

                    try {
                      widget.viewModel.signup.execute((
                      email,
                      password,
                      ));
                    } catch (e) {
                      _showErrorSnackBar("Signup failed: ${e.toString()}");
                    }
                  },
                  child: const Text(
                    "GO",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _showErrorSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
    }
  }
  Widget _buildRoundedTextField({
    required TextEditingController controller,
    required String hint,
    required bool obscure,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Colors.grey,
          fontStyle: FontStyle.italic,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.black26),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.orangeAccent),
        ),
      ),
    );
  }
}
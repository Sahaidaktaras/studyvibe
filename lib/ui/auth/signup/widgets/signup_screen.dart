import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../routing/routes.dart';
//import '../../../core/localization/applocalization.dart';
import '../../../custom_app_bar/widgets/custom_app_bar.dart';
import '../view_models/signup_view_model.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key, required this.viewModel});

  final SignupViewModel viewModel;

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}


class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _repeatPassword = TextEditingController();
  final TextEditingController _userName = TextEditingController();
  final TextEditingController _about = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.viewModel.addListener(() {
      if (widget.viewModel.lastErrorMessage.isNotEmpty) {
        _showErrorSnackBar(widget.viewModel.lastErrorMessage);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: CustomAppBar(title: widget.viewModel.title),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width > 600 ? width * 0.3 : 50,
          ),
          child: Form(
            key: _formKey,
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

                // EMAIL
                _buildRoundedTextFormField(
                  controller: _email,
                  hint: "Email",
                  obscure: false,
                  validator: _validateEmail,
                ),
                const SizedBox(height: 12),

                // PASSWORD
                _buildRoundedTextFormField(
                  controller: _password,
                  hint: "Password",
                  obscure: true,
                  validator: _validatePassword,
                ),
                const SizedBox(height: 12),

                // REPEAT PASSWORD
                _buildRoundedTextFormField(
                  controller: _repeatPassword,
                  hint: "Repeat Password",
                  obscure: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please repeat your password";
                    }
                    if (value != _password.text) {
                      return "Passwords do not match";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // USERNAME
                _buildRoundedTextFormField(
                  controller: _userName,
                  hint: "Username",
                  obscure: false,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter a username";
                    }
                    if (value.length < 3) {
                      return "Username must be at least 3 characters";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // ABOUT
                _buildRoundedTextFormField(
                  controller: _about,
                  hint: "About myself",
                  obscure: false,
                  validator: (value) {
                    if (value != null && value.length > 150) {
                      return "Description must be less than 150 characters";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // GO BUTTON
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

                      if (_formKey.currentState!.validate()) {
                        try {
                          widget.viewModel.signup.execute((
                          _email.text.trim(),
                          _password.text.trim(),
                          ));
                        } catch (e) {
                          _showErrorSnackBar("Signup failed: ${e.toString()}");
                        }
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

                const SizedBox(height: 12),

                // Back to login
                GestureDetector(
                  onTap: () {
                    context.go(AppRoutes.login);
                  },
                  child: const Text(
                    "Already have an account? Log in.",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }



  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }
    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    if (!emailRegex.hasMatch(value.trim())) {
      return "Invalid email format";
    }
    if (!(value.endsWith('@gmail.com') || value.endsWith('@lpnu.ua'))) {
      return "Only @gmail.com or @lpnu.ua are allowed";
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    if (value.length < 8) {
      return "Password must be at least 8 characters long";
    }
    final hasLetter = RegExp(r'[a-zA-Z]').hasMatch(value);
    final hasDigit = RegExp(r'[0-9]').hasMatch(value);
    if (!hasLetter || !hasDigit) {
      return "Password must contain both letters and numbers";
    }
    if (RegExp(r'[^a-zA-Z0-9]').hasMatch(value)) {
      return "Password can contain only letters and numbers";
    }
    return null;
  }



  Widget _buildRoundedTextFormField({
    required TextEditingController controller,
    required String hint,
    required bool obscure,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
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

  void _showErrorSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }
}

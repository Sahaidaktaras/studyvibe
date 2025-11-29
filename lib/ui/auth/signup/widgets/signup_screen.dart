import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart'; // Не забудь імпорт Provider
import '../../../../routing/routes.dart';
import '../../../custom_app_bar/widgets/custom_app_bar.dart';
import '../view_models/signup_view_model.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  // ViewModel прибрали з конструктора, будемо брати з контексту

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  // Оновлені контролери
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _repeatPasswordController;
  late final TextEditingController _firstNameController; // Замість userName
  late final TextEditingController _lastNameController;  // Нове поле
  late final TextEditingController _aboutController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _repeatPasswordController = TextEditingController();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _aboutController = TextEditingController();

    // Слухаємо помилки ViewModel після побудови віджета
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = context.read<SignupViewModel>();
      viewModel.addListener(() {
        if (viewModel.lastErrorMessage.isNotEmpty && mounted) {
          _showErrorSnackBar(viewModel.lastErrorMessage);
        }
      });
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _repeatPasswordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    // Отримуємо VM з провайдера
    final viewModel = context.watch<SignupViewModel>();

    return Scaffold(
      appBar: CustomAppBar(title: viewModel.title),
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
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

                // --- FIRST NAME ---
                _buildRoundedTextFormField(
                  controller: _firstNameController,
                  hint: "First Name",
                  obscure: false,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return "Enter first name";
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // --- LAST NAME ---
                _buildRoundedTextFormField(
                  controller: _lastNameController,
                  hint: "Last Name",
                  obscure: false,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return "Enter last name";
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // --- EMAIL ---
                _buildRoundedTextFormField(
                  controller: _emailController,
                  hint: "Email",
                  obscure: false,
                  validator: _validateEmail,
                ),
                const SizedBox(height: 12),

                // --- PASSWORD ---
                _buildRoundedTextFormField(
                  controller: _passwordController,
                  hint: "Password",
                  obscure: true,
                  validator: _validatePassword,
                ),
                const SizedBox(height: 12),

                // --- REPEAT PASSWORD ---
                _buildRoundedTextFormField(
                  controller: _repeatPasswordController,
                  hint: "Repeat Password",
                  obscure: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Repeat your password";
                    if (value != _passwordController.text) return "Passwords do not match";
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // --- ABOUT (Опціонально) ---
                // Примітка: Поки що наша команда signup не приймає поле 'about'.
                // Ми залишаємо його в UI, але дані не будуть відправлені, поки ми не оновимо ViewModel.
                _buildRoundedTextFormField(
                  controller: _aboutController,
                  hint: "About myself (optional)",
                  obscure: false,
                  validator: (value) {
                    if (value != null && value.length > 150) {
                      return "Description must be less than 150 characters";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // --- GO BUTTON ---
                // Використовуємо ListenableBuilder для кнопки, щоб показувати Loading
                ListenableBuilder(
                  listenable: viewModel.signup,
                  builder: (context, _) {
                    return SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        // Блокуємо кнопку, якщо йде завантаження
                        onPressed: viewModel.signup.running
                            ? null
                            : () async {
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          if (_formKey.currentState!.validate()) {
                            // Виконуємо команду
                            await viewModel.signup.execute((
                            email: _emailController.text.trim(),
                            password: _passwordController.text.trim(),
                            firstName: _firstNameController.text.trim(),
                            lastName: _lastNameController.text.trim(),
                            // about: _aboutController.text.trim() // Додамо це пізніше в VM
                            ));

                            // Якщо успішно - переходимо на Home
                            if (viewModel.signup.completed && !viewModel.signup.error) {
                              if (context.mounted) context.go(AppRoutes.home);
                            }
                          }
                        },
                        child: viewModel.signup.running
                            ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2)
                        )
                            : const Text(
                          "GO",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 12),

                // Back to login
                GestureDetector(
                  onTap: () {
                    context.go(AppRoutes.login);
                  },
                  child: const Text(
                    "Already have an account? Log in.",
                    style: TextStyle(color: Colors.blue, fontSize: 13),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- ВАЛІДАТОРИ ---

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }
    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    if (!emailRegex.hasMatch(value.trim())) {
      return "Invalid email format";
    }
    // Ти можеш розкоментувати це, якщо потрібні специфічні домени
    // if (!(value.endsWith('@gmail.com') || value.endsWith('@lpnu.ua'))) {
    //   return "Only @gmail.com or @lpnu.ua are allowed";
    // }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    if (value.length < 6) { // Зменшив до 6 для тестів, можеш повернути 8
      return "Password must be at least 6 characters long";
    }
    // Для тестів можна спростити валідацію, або залишити як є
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
        hintStyle: const TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        filled: true,
       // fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }
}
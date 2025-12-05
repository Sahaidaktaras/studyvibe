import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/profile_view_model.dart';
import '../../custom_app_bar/widgets/custom_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Consumer слухає зміни у ViewModel і перебудовує builder, коли викликається notifyListeners
    return Consumer<ProfileViewModel>(
      builder: (context, viewModel, child) {

        // 1. СТАН ЗАВАНТАЖЕННЯ
        if (viewModel.isLoading) {
          return Scaffold(
            appBar: CustomAppBar(title: viewModel.title),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        // 2. СТАН ПОМИЛКИ
        if (viewModel.errorMessage != null) {
          return Scaffold(
            appBar: CustomAppBar(title: viewModel.title),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text("Error: ${viewModel.errorMessage}"),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: viewModel.loadUserProfile,
                    child: const Text("Retry"),
                  )
                ],
              ),
            ),
          );
        }

        // 3. СТАН ДАНИХ (Юзер завантажений)
        final user = viewModel.user;

        // Перестраховка, якщо завантаження завершилось, але юзера чомусь немає
        if (user == null) {
          return Scaffold(
            appBar: CustomAppBar(title: viewModel.title),
            body: const Center(child: Text("User not found")),
          );
        }

        return Scaffold(
          appBar: CustomAppBar(title: viewModel.title),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---- HEADER ----
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Аватар: якщо є URL картинки, показуємо її, інакше - літери
                        CircleAvatar(
                          radius: 32,
                          backgroundImage: user.picture != null && user.picture!.isNotEmpty
                              ? NetworkImage(user.picture!)
                              : null,
                          child: (user.picture == null || user.picture!.isEmpty)
                              ? Text(
                            user.firstName[0].toUpperCase(), // Перша літера імені
                            style: const TextStyle(fontSize: 24),
                          )
                              : null,
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Ім'я з бази даних
                            Text(
                                viewModel.fullName,
                                style: GoogleFonts.pangolin(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold)),

                            // "Про себе" з бази даних
                            Text(
                                user.about != null && user.about!.isNotEmpty
                                    ? user.about!
                                    : '',
                                style: GoogleFonts.pangolin(fontSize: 14, fontStyle: FontStyle.italic)),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 20),

                    // ---- NAVIGATION TABS ----
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _tabItem("FRIENDS"),
                        _tabItem("PHOTO"),
                        _tabItem("PAGE"),
                      ],
                    ),
                    const Divider(),

                    const SizedBox(height: 20),

                    // ---- ACHIEVEMENTS (Поки статика або треба брати з GoalsRepository) ----
                    Text("ACHIEVEMENTS:",
                        style: GoogleFonts.pangolin(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    // Тут можна додати логіку відображення виконаних цілей пізніше
                    Text("0 goals completed yet",
                        style: GoogleFonts.pangolin(fontSize: 16)),
                    const SizedBox(height: 25),

                    // ...
                    Text("MY EMAIL:",
                        style: GoogleFonts.pangolin(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),

                    // ВИВОДИМО EMAIL
                    Text(user.email, // <--- Тепер це поле є в моделі
                        style: GoogleFonts.pangolin(fontSize: 16)),

                    const SizedBox(height: 8),

                    // Text("User ID: ${user.id}",
                    //     style: GoogleFonts.pangolin(fontSize: 12, color: Colors.grey)),

                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _tabItem(String title) {
    return Expanded(
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(title, style: GoogleFonts.pangolin(fontSize: 16)),
      ),
    );
  }
}
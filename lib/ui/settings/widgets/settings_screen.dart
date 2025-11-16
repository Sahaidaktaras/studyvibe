import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/settings_view_model.dart';
import '../../core/localization/applocalization.dart';
import '../../custom_app_bar/widgets/custom_app_bar.dart';
import '../../core/themes/switcher_theme.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final themeNotifier = context.watch<ThemeNotifier>();
    final viewModel = context.watch<SettingsViewModel>();


        return Scaffold(
          appBar: CustomAppBar(title: viewModel.title),
          body: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'LANGUAGE:',
                          style: GoogleFonts.pangolin(fontSize: 20),
                        ),
                        const SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            final newLang = viewModel.currentLanguage == 'ENG' ? 'UK' : 'ENG';
                           ///setLanguage viewModel.setLanguage(newLang);
                          },
                          child: Text(
                            viewModel.currentLanguage,
                            style: GoogleFonts.pangolin(fontSize: 20),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Text(
                          'THEME:',
                          style: GoogleFonts.pangolin(fontSize: 20),
                        ),
                        const SizedBox(width: 45),
                        GestureDetector(
                          onTap: () {
                            final newTheme = themeNotifier.currentTheme == 'DARK' ? 'LIGHT' : 'DARK';
                            themeNotifier.setCurrentTheme(newTheme);
                          },
                          child: Text(
                           themeNotifier.currentTheme,
                            style: GoogleFonts.pangolin(fontSize: 20),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            viewModel.logout(context);
                          },
                          child: Text(
                            'LOG OUT',
                            style: GoogleFonts.pangolin(fontSize: 20),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              );
            },
          ),
        );
      }
}
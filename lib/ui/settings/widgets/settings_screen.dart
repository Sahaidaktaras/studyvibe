import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/settings_view_model.dart';
import '../../core/localization/applocalization.dart';
import '../../custom_app_bar/widgets/custom_app_bar.dart';
import '../../core/themes/switcher_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, required this.viewModel});

  final SettingsViewModel viewModel;

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  void _toggleLanguage() {
    setState(() {
      widget.viewModel.currentLanguage = widget.viewModel.currentLanguage == 'ENG' ? 'UK' : 'ENG';
    });
  }

  void _toggleTheme() {
    setState(() {
      widget.viewModel.currentTheme = widget.viewModel.currentTheme == 'DARK' ? 'LIGHT' : 'DARK';
      context.read<ThemeNotifier>().changeThemeMod(widget.viewModel.currentTheme);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsViewModel>(
      builder: (context, viewModel, child) {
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
                          style: GoogleFonts.pangolin(
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(width: 20),
                        GestureDetector(
                          onTap: _toggleLanguage,
                          child: Text(
                            viewModel.currentLanguage,
                            style: GoogleFonts.pangolin(
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Text(
                          'THEME:',
                          style: GoogleFonts.pangolin(
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(width: 45),
                        GestureDetector(
                          onTap: _toggleTheme,
                          child: Text(
                            viewModel.currentTheme,
                            style: GoogleFonts.pangolin(
                              fontSize: 20,
                            ),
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
                            style: GoogleFonts.pangolin(
                              fontSize: 20,
                            ),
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
      },
    );
  }
}

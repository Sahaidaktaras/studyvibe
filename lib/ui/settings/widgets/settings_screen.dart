import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/settings_view_model.dart';
import '../../core/localization/applocalization.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, required this.viewModel});

  final SettingsViewModel viewModel;

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String currentLanguage = 'ENG';
  String currentTheme = 'DARK';

  void _toggleLanguage() {
    setState(() {
      currentLanguage = currentLanguage == 'ENG' ? 'UK' : 'ENG';
    });
  }

  void _toggleTheme() {
    setState(() {
      currentTheme = currentTheme == 'DARK' ? 'LIGHT' : 'DARK';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  alignment: Alignment.centerLeft,
                  child: RichText(
                    text: TextSpan(
                      text: 'StudyVibe',
                      style: GoogleFonts.schoolbell(
                        fontSize: 27,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.centerRight,
                  child: RichText(
                    textAlign: TextAlign.right,
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      text: viewModel.title,
                      style: GoogleFonts.pangolin(
                        fontSize: 24,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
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
                            currentLanguage,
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
                            currentTheme,
                            style: GoogleFonts.pangolin(
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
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

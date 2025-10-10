import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/calendar_view_model.dart';
import '../../../config/assets.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key, required this.viewModel});

  final CalendarViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Consumer<CalendarViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              viewModel.title,
              style: GoogleFonts.roboto(fontSize: 24),
            ),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppAssets.iconSvg,
                  width: 50,
                  height: 50,
                ),
                const SizedBox(height: 16),
                Text(
                  'Екран Календар',
                  style: GoogleFonts.roboto(fontSize: 20),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.go('/auth'),
                  child: Text(
                    'Перейти до Автентифікації',
                    style: GoogleFonts.roboto(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
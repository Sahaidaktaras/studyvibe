import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/materials_view_model.dart';
import '../../../config/assets.dart';

class MaterialsScreen extends StatelessWidget {
  const MaterialsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MaterialsViewModel>(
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
                  'Екран Матеріали',
                  style: GoogleFonts.roboto(fontSize: 20),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.go('/stud_space'),
                  child: Text(
                    'Перейти до StudSpace',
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
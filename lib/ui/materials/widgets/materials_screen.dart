import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/materials_view_model.dart';
import '../../../config/assets.dart';

class MaterialsScreen extends StatelessWidget {
  const MaterialsScreen({super.key, required this.viewModel});

  final MaterialsViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Consumer<MaterialsViewModel>(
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
        );
      },
    );
  }
}
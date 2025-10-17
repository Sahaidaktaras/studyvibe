import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/materials_view_model.dart';
import '../../../config/assets.dart';
import '../../custom_app_bar/widgets/custom_app_bar.dart';

class MaterialsScreen extends StatelessWidget {
  const MaterialsScreen({super.key, required this.viewModel});

  final MaterialsViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Consumer<MaterialsViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: CustomAppBar(title: viewModel.title),
        );
      },
    );
  }
}
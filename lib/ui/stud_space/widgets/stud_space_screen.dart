import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/stud_space_view_model.dart';
import '../../../config/assets.dart';
import '../../custom_app_bar/widgets/custom_app_bar.dart';

class StudSpaceScreen extends StatelessWidget {
  const StudSpaceScreen({super.key, required this.viewModel});

  final StudSpaceViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Consumer<StudSpaceViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: CustomAppBar(title: viewModel.title),
        );
      },
    );
  }
}

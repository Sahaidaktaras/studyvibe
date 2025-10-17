import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
//import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/home_view_model.dart';
//import '../../../config/assets.dart';
import '../../core/localization/applocalization.dart';
import '../../custom_app_bar/widgets/custom_app_bar.dart';
import '../../../routing/routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.viewModel});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: CustomAppBar(title: viewModel.title),
          ///part only for lab3
          // ТІЛО
          body: ListView.builder(
            itemCount: 10, // поки просто 10 рядків
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade400),
                  ),
                ),
                child: Text(
                  "GOAL #${index + 1} - Sample Goal",
                  style: GoogleFonts.pangolin(fontSize: 18),
                ),
              );
            },
          ),

          // ПЛЮС КНОПКА
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.white,
            shape: const CircleBorder(),
            elevation: 3,
            onPressed: () => context.go(AppRoutes.add_goal),
            child: const Icon(Icons.add, color: Colors.blue, size: 30),
          ),
          /// end part only for lab3
        );
      },
    );
  }
}

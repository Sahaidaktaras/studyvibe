import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/profile_view_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.viewModel});
  final ProfileViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileViewModel>(
      builder: (context, viewModel, child) {
        final isWide = MediaQuery.of(context).size.width > 800;

        return Scaffold(
          appBar: AppBar(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('StudyVibe',
                    style: GoogleFonts.schoolbell(
                        fontSize: 26, color: Colors.black)),
                Text('MYPROFILE',
                    style: GoogleFonts.pangolin(
                        fontSize: 22, color: Colors.black)),
              ],
            ),
            backgroundColor: Colors.deepOrangeAccent,
          ),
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
                        const CircleAvatar(radius: 32),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Sahaidak Taras",
                                style: GoogleFonts.pangolin(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold)),
                            Text('"Don\'t give up"',
                                style: GoogleFonts.pangolin(fontSize: 14)),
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

                    // ---- ACHIEVEMENTS ----
                    Text("ACHIEVEMENTS:",
                        style: GoogleFonts.pangolin(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text("3. I AM NOT FROM bRITAN",
                        style: GoogleFonts.pangolin(fontSize: 16)),
                    const SizedBox(height: 25),

                    // ---- GOALS ----
                    Text("MY GOALS:",
                        style: GoogleFonts.pangolin(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text("3. I AM NOT FROM bRITAN",
                        style: GoogleFonts.pangolin(fontSize: 16)),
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

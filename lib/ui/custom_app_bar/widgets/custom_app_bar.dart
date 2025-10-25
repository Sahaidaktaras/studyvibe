import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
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
                text: title,  // Використовуємо переданий title
                style: GoogleFonts.pangolin(
                  fontSize: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);  // Стандартна висота AppBar
}
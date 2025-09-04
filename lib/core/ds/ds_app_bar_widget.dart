import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DSAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const DSAppBarWidget({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: false,
      title: Text(
        'Moments',
        style: GoogleFonts.schoolbell(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_outlined),
        ),
      ],
    );
  }
}

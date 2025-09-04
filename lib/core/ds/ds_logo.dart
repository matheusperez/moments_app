import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DsLogo extends StatelessWidget {
  const DsLogo({super.key, this.fontSize = 20, this.padding, this.color});
  final double fontSize;
  final EdgeInsetsGeometry? padding;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      child: Text(
        'Moments',
        style: GoogleFonts.schoolbell(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}

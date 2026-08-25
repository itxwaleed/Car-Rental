import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTextStyles {
  static TextStyle displayLarge  = GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.w700);
  static TextStyle headlineLarge = GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.w700);
  static TextStyle headlineMed   = GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600);
  static TextStyle titleLarge    = GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600);
  static TextStyle titleMed      = GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500);
  static TextStyle bodyLarge     = GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400);
  static TextStyle bodyMedium    = GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w400);
  static TextStyle bodySmall     = GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400);
  static TextStyle labelLarge    = GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600);
  static TextStyle caption       = GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w400);
}

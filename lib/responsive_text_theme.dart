import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';

double responsiveFontSize(BuildContext context, double mobile, double tablet, double desktop) {
  return ResponsiveValue<double>(
    context,
    defaultValue: mobile,
    conditionalValues: [
      Condition.largerThan(name: TABLET, value: tablet),
      Condition.largerThan(name: DESKTOP, value: desktop),
    ],
  ).value;
}

TextTheme buildResponsiveTextTheme(BuildContext context) {
  final baseFont = GoogleFonts.plusJakartaSans();

  return TextTheme(
    headlineLarge: baseFont.copyWith(
      fontSize: responsiveFontSize(context, 36, 28, 24),
      fontWeight: FontWeight.w600,
      color: Colors.black,
    ),
    headlineMedium: baseFont.copyWith(
      fontSize: responsiveFontSize(context, 28, 24, 20),
      fontWeight: FontWeight.w600,
      color: Colors.black,
    ),
    bodyLarge: baseFont.copyWith(
      fontSize: responsiveFontSize(context, 16, 15, 14),
      fontWeight: FontWeight.w400,
      color: Colors.black87,
    ),
    bodyMedium: baseFont.copyWith(
      fontSize: responsiveFontSize(context, 14, 13, 12),
      fontWeight: FontWeight.w400,
      color: Colors.black87,
    ),
  );
}

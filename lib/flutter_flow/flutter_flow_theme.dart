import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FlutterFlowTheme {
  static FlutterFlowTheme of(BuildContext context) {
    return FlutterFlowTheme();
  }

  Color get primaryBackground => Colors.white;
  Color get secondaryBackground => Color(0xFFF1F4F8);
  Color get primaryText => Color(0xFF14181B);
  Color get secondaryText => Color(0xFF57636C);
  Color get primary => Color(0xFF4B39EF);
  Color get secondary => Color(0xFF39D2C0);
  Color get tertiary => Color(0xFFEE8B60);
  Color get alternate => Color(0xFFE0E3E7);
  Color get error => Color(0xFFFF5963);
  Color get success => Color(0xFF249689);
  Color get warning => Color(0xFFF9CF58);
  Color get accent1 => Color(0x4C4B39EF);
  Color get accent2 => Color(0x4C39D2C0);
  Color get accent3 => Color(0x4CEE8B60);
  Color get accent4 => Color(0xCCFFFFFF);

  TextStyle get headlineMedium => GoogleFonts.outfit(
        color: primaryText,
        fontSize: 24,
        fontWeight: FontWeight.w500,
      );
  TextStyle get titleMedium => GoogleFonts.readexPro(
        color: primaryText,
        fontSize: 18,
        fontWeight: FontWeight.w500,
      );
  TextStyle get titleSmall => GoogleFonts.readexPro(
        color: primaryText,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      );
  TextStyle get bodyMedium => GoogleFonts.readexPro(
        color: primaryText,
        fontSize: 14,
        fontWeight: FontWeight.normal,
      );
  TextStyle get bodyLarge => GoogleFonts.readexPro(
        color: primaryText,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      );
  TextStyle get labelMedium => GoogleFonts.readexPro(
        color: secondaryText,
        fontSize: 14,
        fontWeight: FontWeight.normal,
      );
}

extension TextStyleHelper on TextStyle {
  TextStyle override({
    String? fontFamily,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    FontStyle? fontStyle,
    bool? useGoogleFonts,
    TextDecoration? decoration,
    double? lineHeight,
  }) =>
      this.copyWith(
        fontFamily: fontFamily,
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
        fontStyle: fontStyle,
        decoration: decoration,
        height: lineHeight,
      );
}

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Colors.indigo,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    fontFamily: GoogleFonts.manrope().fontFamily,
    textTheme: GoogleFonts.manropeTextTheme(ThemeData.light().textTheme),
    colorScheme: const ColorScheme.light(primary: Colors.indigoAccent),
  );

  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: Colors.grey.shade900,
    primaryColor: Colors.indigo,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    fontFamily: GoogleFonts.manrope().fontFamily,
    textTheme: GoogleFonts.manropeTextTheme(ThemeData.dark().textTheme),
    colorScheme: const ColorScheme.dark(primary: Colors.indigoAccent),
  );
}

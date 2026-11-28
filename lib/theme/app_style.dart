import 'package:flutter/material.dart';

// Shared Campus Companion styles adapted from the Midterm application.
class AppStyle {
  AppStyle._();
  static const Color green = Color(0xFF206B4B);
  static const Color paleGreen = Color(0xFFE4F1E9);
  static const Color avatarGreen = Color(0xFFC7E3D3);
  static const Color background = Color(0xFFF5F8F5);
  static const Color ink = Color(0xFF23362D);
  static const Color muted = Color(0xFF52665B);
  static const Color line = Color(0xFFDCE6DF);

  // Semantic accent colors complement (not replace) the Midterm palette.
  static const Color rating = Color(0xFFA16C16);
  static const Color error = Color(0xFFA24738);
  static const Color errorSurface = Color(0xFFFCEAE6);
  static const Color errorBorder = Color(0xFFD6A29B);
  static const double panelRadius = 16;
  static const double buttonRadius = 12;
  static const double cardSpacing = 12;

  static const TextStyle detailTitle = TextStyle(
    color: ink, fontSize: 22, fontWeight: FontWeight.w700,
  );
  static const TextStyle cardTitle = TextStyle(
    color: ink, fontSize: 16, fontWeight: FontWeight.w600,
  );
  static const TextStyle label = TextStyle(
    color: green, fontSize: 13, fontWeight: FontWeight.w700,
  );
  static const TextStyle caption = TextStyle(
    color: muted, fontSize: 13, height: 1.35,
  );
  static const TextStyle sectionTitle = TextStyle(
    color: green,
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle body = TextStyle(
    color: ink,
    fontSize: 15,
    height: 1.45,
  );

  static BoxDecoration panel({Color color = Colors.white}) {
    return BoxDecoration(
      color: color,
      border: Border.all(color: line),
      borderRadius: BorderRadius.circular(panelRadius),
    );
  }

  static ButtonStyle primaryButton() {
    return ElevatedButton.styleFrom(
      backgroundColor: green,
      foregroundColor: Colors.white,
      minimumSize: const Size(0, 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(buttonRadius)),
      elevation: 0,
      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
    );
  }
  // Refresh is a secondary action; retry remains visually prominent.
  static ButtonStyle secondaryButton() => ElevatedButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: green,
    minimumSize: const Size(0, 48),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(buttonRadius)),
    side: const BorderSide(color: green),
    elevation: 0,
    textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
  );

  // Wrap lets icon/label actions remain usable at increased text scales.
  static Widget actionLabel(String label, IconData icon) => Wrap(
    alignment: WrapAlignment.center,
    crossAxisAlignment: WrapCrossAlignment.center,
    spacing: 8,
    runSpacing: 4,
    children: [ExcludeSemantics(child: Icon(icon, size: 20)),
      Text(label, textAlign: TextAlign.center)],
  );

  static const double maxContentWidth = 640;
  static const double pagePadding = 16;
  static const double sectionSpacing = 24;

  static const TextStyle welcomeTitle = TextStyle(
    color: green,
    fontSize: 26,
    fontWeight: FontWeight.w700,
  );

  // Reserve extra vertical space for enlarged toolbar text. The title may
  // wrap to two lines on a narrow device without moving the back/menu action.
  static AppBar pageAppBar(BuildContext context, String title) {
    final scaled = MediaQuery.textScalerOf(context).scale(20);
    final desiredHeight = scaled <= 24 ? kToolbarHeight : scaled * 2.4 + 8;
    final halfScreen = MediaQuery.sizeOf(context).height / 2;
    final maximum = halfScreen < kToolbarHeight ? kToolbarHeight : halfScreen;
    final height = desiredHeight > maximum ? maximum : desiredHeight;
    return AppBar(
      toolbarHeight: height,
      title: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
    );
  }

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: green).copyWith(
        primary: green,
        onPrimary: Colors.white,
        surface: Colors.white,
        onSurface: ink,
        error: error,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: green,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: green),
      elevatedButtonTheme: ElevatedButtonThemeData(style: primaryButton()),
    );
  }
}

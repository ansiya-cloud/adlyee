import 'package:flutter/material.dart';


import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primary = Color(0xFF1565C0);
  static const Color primaryDark = Color(0xFF0D47A1);
  static const Color accent = Color(0xFF2196F3);
  static const Color background = Color(0xFFF5F6FA);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF01091B);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color tagNew = Color(0xFF4CAF50);
  static const Color tagUrgent = Color(0xFFF44336);
  static const Color tagFeatured = Color(0xFF9C27B0);
  static const Color tagSuitable = Color(0xFF2196F3);

  static ThemeData get lightTheme => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
        scaffoldBackgroundColor: background,
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: surface,
          elevation: 0,
          iconTheme: IconThemeData(color: textPrimary),
        ),
        useMaterial3: true,
      );
}
// class AppTheme {
//   static ThemeData getTheme(AppThemeMode mode) {
//     switch (mode) {
//       case AppThemeMode.dark:
//         return _darkTheme;
//       case AppThemeMode.light:
//         return _lightTheme;
//     }
//   }

//   static ThemeData get _lightTheme => ThemeData(
//         scaffoldBackgroundColor: ColorResources.white,
//         textTheme: const TextTheme(
//           // bodyMedium: baseTestStyle,
//           // headlineSmall: baseHeadingStyle,
//         ),
//         appBarTheme: const AppBarTheme(
//           systemOverlayStyle: SystemUiOverlayStyle(
//             statusBarColor: Colors.transparent,
//           ),
//         ),
//       );
//   static ThemeData get _darkTheme => ThemeData(
//         scaffoldBackgroundColor: const Color(0xFF191B20),
//         textTheme: const TextTheme(
//          // bodyMedium: baseTestStyle,
//          // headlineSmall: baseHeadingStyle,
//         ),
//         appBarTheme: const AppBarTheme(
//           systemOverlayStyle: SystemUiOverlayStyle(
//             statusBarColor: Colors.transparent,
//           ),
//         ),
//       );
//   static ThemeData get _premiumTheme => ThemeData(
//         scaffoldBackgroundColor: const Color(0xFF211D1D),
//         textTheme: const TextTheme(
//          //
//         ),
//         appBarTheme: const AppBarTheme(
//           systemOverlayStyle: SystemUiOverlayStyle(
//             statusBarColor: Colors.transparent,
//           ),
//         ),
//       );

  // static PinTheme get defaultPinTheme => PinTheme(
  //       // width: 70,
  //       // height: 70,
  //       margin: const EdgeInsets.all(1),
  //       textStyle: const TextStyle(
  //         fontSize: 20,
  //         color: ColorResources.textColor,
  //
  //         fontWeight: FontWeight.w600,
  //       ),
  //       decoration: BoxDecoration(
  //         color: ColorResources.secondary,
  //         border: Border.all(
  //           color: ColorResources.secondary,
  //         ),
  //         borderRadius: BorderRadius.circular(16),

  //       ),
  //     );

  // static PinTheme get focusedPinTheme => defaultPinTheme.copyDecorationWith(
  //       border: Border.all(color: ColorResources.secondary),
  //       borderRadius: BorderRadius.circular(16),
  //     );

  // static PinTheme get submittedPinTheme => defaultPinTheme.copyWith(
  //       decoration: defaultPinTheme.decoration?.copyWith(
  //         color: ColorResources.secondary,
  //       ),
  //     );


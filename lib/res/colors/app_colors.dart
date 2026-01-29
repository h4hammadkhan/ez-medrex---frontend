import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFFD1FFFB);
  static const Color primaryLight = Color(0xFFDAF7F0);
  static const Color primaryLittleDark = Color.fromARGB(255, 140, 255, 228);
  static const Color primaryDark = Color(0xFF0A00B6);

  // Secondary Colors
  static const Color secondary = Color(0xFFFF6D00);
  static const Color secondaryLight = Color(0xFFFF9E40);
  static const Color secondaryDark = Color(0xFFC43E00);

  // Background Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color white = Colors.white;
  static const Color black = Colors.black;

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF5D5D5D);

  static const Color textFieldHint = Color(0xFFB0B0B0);
  static const Color otpBorderColor = Color(0xFF777777);

  // Button Colors
  static const Color buttonPrimary = Color(0xFF00BDAC);
  static const Color buttonSecondary = secondary;
  static const Color buttonDisabled = Color(0xFFBDBDBD);

  // Border Colors
  static const Color border = Color(0xFFDDDDDD);

  // Error & Success Colors
  static const Color error = Color(0xFFD32F2F);
  static const Color editButtonBackgroud = Color.fromARGB(255, 254, 227, 226);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFFBC02D);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color(0xffCCFFFA),
      Color(0xff5CF0E3),
      Color(0xffCCFFFA),
    ],
    begin: Alignment.topRight,
    end: Alignment.topRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryMainGradient = LinearGradient(
    colors: [
      Color(0xFF00FFA6),
      Color(0xFF01DE92),
      Color(0xFF00BDAC),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    tileMode: TileMode.repeated,
  );
  static const LinearGradient primaryMainGradientLight = LinearGradient(
    colors: [
      Color.fromARGB(50, 0, 255, 166),
      Color.fromARGB(50, 1, 222, 145),
      Color.fromARGB(50, 0, 189, 173),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    tileMode: TileMode.repeated,
  );
  static const LinearGradient primaryMainGradientLeftToRight = LinearGradient(
    colors: [
      Color(0xFF01DE92),
      Color(0xFF00BDAC),
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    tileMode: TileMode.repeated,
  );
  static const LinearGradient primaryMainGradientBottomToUp = LinearGradient(
    colors: [
      Color(0xFF01DE92),
      Color(0xFF00BDAC),
    ],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    tileMode: TileMode.repeated,
  );
}

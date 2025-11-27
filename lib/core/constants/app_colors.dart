import 'package:flutter/material.dart';

class AppColors {
  static const Color darkBg = Color(0xFF160A2D);
  static const Color lightBg = Color(0xFF211141);
  static const Color gradClrLeft = Color(0xFF4937F0);
  static const Color gradClrRight = Color(0xFF9244F0);
  static const Color grad2ClrLeft = Color(0xFFEEB378);
  static const Color grad2ClrRight = Color(0xFFB35ED3);
  static const Color white = Color(0xFFFFFFFF);
  static const Color purpleStar = Color(0xFFA141F2);
  static const Color orangeStar = Color(0xFFF67F03);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFE0E0E0);
  static const Color textTertiary = Color(0xFFB8B8B8);

  static LinearGradient getPrimaryGradient() {
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [gradClrLeft, gradClrRight],
    );
  }

  static LinearGradient getCardGradient() {
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [gradClrLeft, gradClrRight],
    );
  }

  static LinearGradient getBackgroundGradient() {
    return const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [darkBg, lightBg, darkBg],
      stops: [0.0, 0.5, 1.0],
    );
  }

  static LinearGradient getDateCardGradient() {
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [orangeStar, grad2ClrRight],
    );
  }

  static LinearGradient getIdCardGradient() {
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [purpleStar, gradClrRight],
    );
  }

  static LinearGradient getCategoryGradient(String category) {
    if (category == 'Design') {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [purpleStar, gradClrRight],
      );
    } else {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [orangeStar, grad2ClrRight],
      );
    }
  }
}

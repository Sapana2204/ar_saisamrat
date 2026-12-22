
import 'package:flutter/material.dart';

// ==========================================
// BRAND COLORS
// ==========================================

const Color primary = Color(0xFFFF8904);
const Color lightPrimary = Color(0xFFFFD2BA);
const Color darkPrimary = Color(0xFFD96A2B);

const Color primary50 = Color(0xFFFFF8F4);
const Color primary100 = Color(0xFFFFEDE4);
const Color primary200 = Color(0xFFFFD9C7);
const Color primary300 = Color(0xFFFFC0A0);
const Color primary400 = Color(0xFFF7A172);
const Color primary500 = Color(0xFFF28C5B);
const Color primary600 = Color(0xFFD96A2B);
const Color primary700 = Color(0xFFB8501F);
const Color primary800 = Color(0xFF8F3F1E);
const Color primary900 = Color(0xFF6F321B);

// ==========================================
// SECONDARY COLORS
// ==========================================

const Color secondary = Color(0xFF22A06B);
const Color lightSecondary = Color(0xFF6FCFA5);
const Color darkSecondary = Color(0xFF167A50);

const Color accent = Color(0xFFFFD9C7);

// ==========================================
// BACKGROUND COLORS
// ==========================================

const Color backgroundColor = Color(0xFFF7FAFC);
const Color scaffoldBackground = Color(0xFFF7FAFC);
const Color cardColor = Color(0xFFFFFFFF);
const Color white = Color(0xFFFFFFFF);

const Color surfaceBase = Color(0xFFFFFFFF);
const Color surfacePage = Color(0xFFF7FAFC);
const Color surfaceSoft = Color(0xFFFAFBFC);
const Color surfaceSoft2 = Color(0xFFF1F5F9);
const Color surfaceSoft3 = Color(0xFFE5EAF0);

// ==========================================
// TEXT COLORS
// ==========================================

const Color textPrimary = Color(0xFF2F3A4A);
const Color textSecondary = Color(0xFF6B778C);
const Color textLight = Color(0xFF94A3B8);

// ==========================================
// BORDER COLORS
// ==========================================

const Color borderColor = Color(0xFFE8EDF3);
const Color borderStrong = Color(0xFFCBD5E1);
const Color dividerColor = Color(0xFFF1F5F9);

// ==========================================
// NEUTRAL COLORS
// ==========================================

const Color black = Color(0xFF000000);
const Color grey = Color(0xFF8E98A8);
const Color lightGrey = Color(0xFFF1F5F9);

// ==========================================
// GRADIENTS
// ==========================================

const LinearGradient primaryGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    Color(0xFFF7A172),
    darkPrimary,
  ],
);

const LinearGradient secondaryGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    secondary,
    darkSecondary,
  ],
);

const LinearGradient buttonGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [
    primary500,
    darkPrimary,
  ],
);

const LinearGradient softGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFFFFEDE4),
    Color(0xFFFFD9C7),
  ],
);

// ==========================================
// UI COLORS
// ==========================================

const Color buttonColor = primary;
const Color buttonTextColor = white;

const Color inputFillColor = Colors.white;
const Color inputBorderColor = borderColor;
const Color focusedBorderColor = primary;

const Color selectedColor = primary;
const Color unselectedColor = Color(0xFFF1F5F9);

// ==========================================
// STATUS COLORS
// ==========================================

const Color successColor = Color(0xFF22A06B);
const Color errorColor = Color(0xFFE25555);
const Color warningColor = Color(0xFFE5A100);
const Color infoColor = Color(0xFF4F8FD9);

// ==========================================
// SHADOW COLORS
// ==========================================

const Color shadowSoft = Color(0x142F3A4A);
const Color shadowPrimary = Color(0x2EF28C5B);

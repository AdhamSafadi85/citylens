import 'package:flutter/material.dart';

/// כל צבעי האפליקציה במקום אחד. אין לכתוב ערך hex בשום קובץ אחר.
/// המספר בהערה = יחס ניגודיות (WCAG). דרישה: ≥ 4.5:1 (NFR-10).
abstract final class AppColors {
  // --- בסיס ---
  static const primary = Color(0xFF1B5E4A);
  static const onPrimary = Color(0xFFFFFFFF); // 7.65

  /// רק לפעולה החשובה ביותר במסך (למשל "צלם עכשיו"). לא חלק מ-ColorScheme בכוונה.
  static const accent = Color(0xFFF5A623);
  static const onAccent = Color(0xFF1C1F1E); // 8.20

  static const background = Color(0xFFF6F7F5);
  static const surface = Color(0xFFFFFFFF);
  static const text = Color(0xFF1C1F1E); // 15.46 על background
  static const textSecondary = Color(0xFF5F6B66); // 5.17 על background
  static const error = Color(0xFFB3261E); // 6.08 על background
  static const onError = Color(0xFFFFFFFF); // 6.54

  // --- סטטוס תקלה (טקסט לבן על כולם) ---
  static const statusReceived = Color(0xFF455A64); // 7.24
  static const statusPlanned = Color(0xFFB45309); // 5.02
  static const statusFixed = Color(0xFF2E7D32); // 5.13
  static const onStatus = Color(0xFFFFFFFF);

  // --- חומרה 1–5. תמיד להציג גם את המספר, לא רק צבע. ---
  static const severity1 = Color(0xFF7CB342); // 6.63 עם טקסט כהה
  static const severity2 = Color(0xFFF9A825); // 8.43 עם טקסט כהה
  static const severity3 = Color(0xFFFB8C00); // 7.00 עם טקסט כהה
  static const severity4 = Color(0xFFC62828); // 5.62 עם טקסט לבן
  static const severity5 = Color(0xFF8E1414); // 9.29 עם טקסט לבן
  static const onSeverityLight = Color(0xFF1C1F1E); // לחומרה 1–3
  static const onSeverityDark = Color(0xFFFFFFFF); // לחומרה 4–5

  // --- מצב נסיעה (S-3), רקע כהה ---
  static const driveBackground = Color(0xFF121614);
  static const driveText = Color(0xFFFFFFFF); // 18.25
  static const driveTextSecondary = Color(
    0xFF9AA6A1,
  ); // 7.25 (#5F6B66 נותן רק 3.29)
}

import 'package:flutter/material.dart';

abstract class AppColors {
  // ─── Surfaces ────────────────────────────────────────────────
  /// Absolute darkest background — the "deep space" base layer
  static const Color backgroundDeepest = Color(0xFF0D0D1A);

  /// Main scaffold/screen background
  static const Color background = Color(0xFF12121F);

  /// Primary card and content container background
  static const Color cardSurface = Color(0xFF1E1E2C);

  /// Elevated nested elements inside cards (e.g. episode selectors)
  static const Color cardSurfaceHigh = Color(0xFF292937);

  /// Highest elevation surface — used for secondary action buttons
  static const Color cardSurfaceHighest = Color(0xFF33333F);

  // ─── Primary (Purple) ────────────────────────────────────────
  /// Primary accent — light lavender, used for CTA gradient start & shadow tint
  static const Color primary = Color(0xFFD2BCFF);

  /// Primary container — deeper purple, CTA gradient end & active tab indicator
  static const Color primaryContainer = Color(0xFF7C5CBF);

  /// Text/icons placed ON primary container backgrounds
  static const Color onPrimaryContainer = Color(0xFFF8EFFF);

  // ─── Secondary (Gold) ────────────────────────────────────────
  /// Gold accent — scores, ratings, and "Must Watch" badges ONLY
  static const Color scoreGold = Color(0xFFEAC168);

  /// Background behind score chips
  static const Color scoreGoldContainer = Color(0xFF725500);

  // ─── Text ─────────────────────────────────────────────────────
  /// Primary text — never use pure white, this prevents eye strain
  static const Color textPrimary = Color(0xFFE3E0F4);

  /// Secondary text — synopses, subtitles, inactive labels
  static const Color textSecondary = Color(0xFF9A9A9A);

  /// Text on surface variants — chip labels, metadata
  static const Color textOnSurfaceVariant = Color(0xFFB0AECF);

  // ─── Outline & Borders ───────────────────────────────────────
  /// Ghost border — use at 15% opacity only, never as a solid line
  static const Color outlineVariant = Color(0xFF4A4A6A);

  // ─── Glassmorphism ───────────────────────────────────────────
  /// Nav bar / header glass overlay — apply at 60–80% opacity with 20px blur
  static const Color glassOverlay = Color(0xFF0D0D1A);

  // ─── Gradients ───────────────────────────────────────────────
  /// Primary CTA gradient — use from [primary] to [primaryContainer] at 135°
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryContainer],
  );

  /// Hero banner scrim — bottom gradient over poster images for text legibility
  static const LinearGradient bannerScrim = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, backgroundDeepest],
  );
}
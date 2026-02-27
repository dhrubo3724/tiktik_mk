import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Brand Colors ── Gen-Z Beauty / Fashion palette
  static const Color primary = Color(0xFFFF2D78); // Hot Pink / Fuchsia
  static const Color secondary = Color(0xFFBF5AF2); // Electric Purple
  static const Color accent = Color(0xFFFF6B6B); // Coral Rose
  static const Color tertiary = Color(0xFFFFB3C6); // Soft Baby Pink

  // ── Background Colors ── Rich dark jewel tones
  static const Color backgroundDark = Color(0xFF0D0D12); // Deep Midnight
  static const Color backgroundCard = Color(0xFF1A1625); // Dark Plum
  static const Color backgroundSurface = Color(0xFF13101C); // Velvet Dark
  static const Color bottomNavBg = Color(0xFF0F0C18); // Near-black purple

  // ── Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB8A6C9); // Muted lavender
  static const Color textHint = Color(0xFF6B5A7E); // Soft purple-grey

  // ── Action Colors
  static const Color like = Color(0xFFFF2D78); // Hot Pink (heart)
  static const Color comment = Color(0xFFFFFFFF);
  static const Color share = Color(0xFFFFFFFF);
  static const Color bookmark = Color(0xFFFFD700); // Gold

  // ── Gradients

  // Primary brand gradient — pink → purple
  static const LinearGradient brandGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // 3-stop glam gradient — pink → purple → coral
  static const LinearGradient glamGradient = LinearGradient(
    colors: [Color(0xFFFF1E88), Color(0xFFBF5AF2), Color(0xFFFF6B6B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Lavender glow — for cards / selected states
  static const LinearGradient lavenderGlow = LinearGradient(
    colors: [Color(0xFF2D1F4A), Color(0xFF1A1625)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Video overlay gradient — dark at bottom for text readability
  static const LinearGradient videoOverlay = LinearGradient(
    colors: [Colors.transparent, Color(0xCC000000)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient darkOverlay = LinearGradient(
    colors: [Color(0x00000000), Color(0xDD000000)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // ── Divider / Border
  static const Color divider = Color(0xFF2A1E3A); // Purple-tinted divider
  static const Color border = Color(0xFF3D2A52); // Purple border

  // ── Status
  static const Color success = Color(0xFF00E676); // Neon green
  static const Color warning = Color(0xFFFFCA28); // Gold
  static const Color error = Color(0xFFFF5252); // Red

  // ── Shimmer (purple-tinted loading)
  static const Color shimmerBase = Color(0xFF1E1830);
  static const Color shimmerHighlight = Color(0xFF2E2445);

  // ── Convenience gradient button decoration
  static BoxDecoration get gradientButtonDecoration => BoxDecoration(
        gradient: brandGradient,
        borderRadius: BorderRadius.circular(12),
      );

  static BoxDecoration get glamButtonDecoration => BoxDecoration(
        gradient: glamGradient,
        borderRadius: BorderRadius.circular(30),
      );
}

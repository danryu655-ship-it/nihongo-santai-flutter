import 'package:flutter/material.dart';

/// Switch tema premium ala video FB "Theme Switch UI Upgrade"
/// (Design & Code With AV, reel 37868831656097425, 1 Des 2026):
/// pil lebar, ikon matahari di kiri dan bulan di kanan, knob bundar
/// yang bergeser halus. Visual saja — ketukan ditangani parent
/// (header: setSoftDark; Pengaturan: _toggleDark + reveal).
class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key, required this.isDark, this.width = 64});

  final bool isDark;

  /// Lebar pil (tinggi selalu 32).
  final double width;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: width,
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: isDark
            ? const LinearGradient(
                colors: [Color(0xFF1B2A44), Color(0xFF0B1220)],
              )
            : null,
        color: isDark ? null : const Color(0xFFE9E9EE),
        border: isDark
            ? null
            : Border.all(color: const Color(0xFFD5D5DC)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.12),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                Icons.wb_sunny,
                size: 14,
                color: isDark
                    ? Colors.white.withValues(alpha: 0.45)
                    : const Color(0xFFF59E0B),
              ),
              Icon(
                Icons.nightlight_round,
                size: 14,
                color: isDark
                    ? Colors.white
                    : Colors.grey.shade400,
              ),
            ],
          ),
          AnimatedAlign(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            alignment:
                isDark ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark ? const Color(0xFF2A2E3A) : Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Icon(
                isDark ? Icons.nightlight_round : Icons.wb_sunny,
                size: 14,
                color: isDark ? Colors.white : const Color(0xFFF59E0B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

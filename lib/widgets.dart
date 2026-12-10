import 'package:flutter/material.dart';

import 'services/app_theme.dart';
import 'data/ui_strings.dart';

/// Warna aksen aplikasi — bisa diganti pengguna dari Pengaturan (bukan
/// lagi konstanta). Semua widget membaca variabel ini saat build, jadi
/// ganti aksen + notifyListeners mewarnai ulang seluruh aplikasi.
Color brand = const Color(0xFF4338CA);
Color brandLight = const Color(0xFFEEF2FF);

/// Terapkan warna aksen baru (nilai ARGB) ke brand + tint terangnya.
void applyAccent(int value) {
  brand = Color(value);
  brandLight = Color.lerp(brand, Colors.white, 0.9)!;
}

/// Pilihan warna aksen di Pengaturan (nama, nilai ARGB).
final accentPresets = <({String name, int value})>[
  (name: tr('accent_indigo'), value: 0xFF4338CA),
  (name: tr('accent_terracotta'), value: 0xFFD97757),
  (name: tr('accent_green'), value: 0xFF15803D),
  (name: tr('accent_rose'), value: 0xFFE11D48),
  (name: tr('accent_purple'), value: 0xFF7C3AED),
  (name: tr('accent_blue'), value: 0xFF2563EB),
  (name: tr('accent_orange'), value: 0xFFEA580C),
];
const Color okGreen = Color(0xFF15803D);
const Color badRed = Color(0xFFB91C1C);

String fmtJPY(num n) {
  final s = n.toInt().toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return '¥$buf';
}

/// Warna tint aksen yang adaptif terhadap mode terang dan gelap.
Color brandTint(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return isDark ? brand.withValues(alpha: 0.20) : brandLight;
}

/// Padding bawah untuk konten yang dapat digulir di atas floating navbar
/// (`extendBody: true`), memakai `MediaQuery.paddingOf(context).bottom`.
EdgeInsets navScrollPadding(
  BuildContext context, {
  double left = 16,
  double top = 12,
  double right = 16,
  // 96 = tinggi navbar mengambang (~60) + margin bawahnya (20) + jeda.
  // Nilai awal Antigravity (16) terlalu kecil: item terakhir list
  // tidak bisa digulir sampai lepas dari navbar (Rias, +57).
  double extraBottom = 96,
}) {
  return EdgeInsets.fromLTRB(
    left,
    top,
    right,
    MediaQuery.paddingOf(context).bottom + extraBottom,
  );
}

/// Kartu adaptif terang/gelap dengan padding standar.
class AppCard extends StatelessWidget {
  const AppCard({super.key, required this.child, this.onTap, this.color});

  final Widget child;
  final VoidCallback? onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = color == null
        ? (isDark ? AppTheme.darkSurface : Colors.white)
        : (isDark && color == brandLight
              ? brand.withValues(alpha: 0.20)
              : color!);
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.grey.shade200;
    final card = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.16 : 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
    if (onTap == null) return card;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: card,
    );
  }
}

/// Judul seksi kecil di atas kartu.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.icon});

  final String text;
  final String? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 18, 2, 8),
      child: Text(
        '${icon != null ? '$icon ' : ''}$text',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: brand,
        ),
      ),
    );
  }
}

/// Tombol utama ungu.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon, size: 18),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: brand,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}

/// Tampilkan snackbar singkat.
void showMsg(BuildContext context, String msg) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
  );
}

/// Dialog konfirmasi sederhana. Kembalikan true bila user menekan Ya.
Future<bool> confirmDialog(
  BuildContext context,
  String title,
  String message,
) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(tr('cancel')),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          style: ElevatedButton.styleFrom(backgroundColor: brand),
          child: Text(tr('confirm_yes'),
              style: TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
  return r ?? false;
}

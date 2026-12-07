import 'dart:io';

import 'package:flutter/material.dart';

import '../services/app_theme.dart';

/// Id wallpaper custom (gambar pilihan pengguna dari galeri).
const String customWallpaperId = 'custom';

/// Satu pilihan wallpaper latar aplikasi (gambar anime 9:16).
class WallpaperOption {
  const WallpaperOption({
    required this.id,
    required this.name,
    required this.emoji,
    required this.asset,
  });

  final String id;
  final String name;
  final String emoji;
  final String asset;
}

/// Wallpaper bawaan aplikasi (7 Des 2026, +68). Gambar AI gaya anime.
const List<WallpaperOption> wallpaperOptions = [
  WallpaperOption(
    id: 'sakura',
    name: 'Sakura',
    emoji: '🌸',
    asset: 'assets/images/wallpaper-sakura.jpg',
  ),
  WallpaperOption(
    id: 'fuji',
    name: 'Gunung Fuji',
    emoji: '🗻',
    asset: 'assets/images/wallpaper-fuji.jpg',
  ),
  WallpaperOption(
    id: 'tokyo-tower',
    name: 'Tokyo Tower',
    emoji: '🗼',
    asset: 'assets/images/wallpaper-tokyo-tower.jpg',
  ),
];

/// Aset gambar untuk [id], atau null bila id tidak dikenal / 'none'.
String? wallpaperAsset(String id) {
  for (final w in wallpaperOptions) {
    if (w.id == id) return w.asset;
  }
  return null;
}

/// Gambar wallpaper yang sedang aktif sebagai [ImageProvider], atau null
/// bila tanpa wallpaper. [customPath] = path file wallpaper custom
/// (dokumen aplikasi); bila file-nya sudah tidak ada, dianggap 'none'.
ImageProvider? wallpaperImage({
  required String wallpaperId,
  String? customPath,
}) {
  if (wallpaperId == customWallpaperId) {
    if (customPath == null || customPath.isEmpty) return null;
    final file = File(customPath);
    if (!file.existsSync()) return null;
    return FileImage(file);
  }
  final asset = wallpaperAsset(wallpaperId);
  return asset == null ? null : AssetImage(asset);
}

/// Latar wallpaper + lapisan redup sewarna tema, supaya teks tetap
/// terbaca. Pakai sebagai body Scaffold: gambar menutupi seluruh layar,
/// [child] tampil di atasnya (dibungkus Positioned.fill).
Widget wallpaperBackdrop({
  required ImageProvider? image,
  required bool dark,
  required Widget child,
}) {
  if (image == null) return child;
  return Stack(
    children: [
      Positioned.fill(
        child: Image(image: image, fit: BoxFit.cover),
      ),
      Positioned.fill(
        child: Container(
          color: AppTheme.bg(dark).withValues(alpha: 0.55),
        ),
      ),
      Positioned.fill(child: child),
    ],
  );
}

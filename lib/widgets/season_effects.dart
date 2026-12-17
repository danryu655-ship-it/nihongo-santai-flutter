import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Efek partikel di dashboard (tab Belajar) ala efek hari raya
/// DasboardReport, disesuaikan tema belajar Jepang:
/// - kelopak sakura jatuh (bawaan),
/// - salju bila wallpaper Gunung Fuji sedang aktif.
///
/// Hanya dua efek itu, hanya di dashboard. Lapisan dekorasi
/// [IgnorePointer] + [RepaintBoundary]: sentuhan/scroll tidak
/// terganggu dan konten di bawahnya tidak ikut repaint. Partikel
/// digambar [CustomPainter] tanpa aset/dependency baru, posisi awal
/// deterministik dari seed tetap. Ticker berhenti saat aplikasi di
/// latar belakang.
enum DashboardEffect { sakura, snow }

/// Overlay efek dashboard. Pasang sebagai lapisan teratas di Stack
/// body, hanya saat tab Belajar aktif.
class DashboardEffectsOverlay extends StatefulWidget {
  const DashboardEffectsOverlay({
    super.key,
    required this.effect,
    required this.dark,
  });

  final DashboardEffect effect;

  /// Mode gelap aktif — warna salju menyesuaikan supaya tetap terlihat.
  final bool dark;

  @override
  State<DashboardEffectsOverlay> createState() =>
      _DashboardEffectsOverlayState();
}

class _DashboardEffectsOverlayState extends State<DashboardEffectsOverlay>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    )..repeat();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (!_controller.isAnimating) _controller.repeat();
    } else {
      _controller.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            size: Size.infinite,
            painter: _DashboardPainter(
              effect: widget.effect,
              dark: widget.dark,
              // Detik berjalan dalam loop 60 detik.
              t: _controller.value * 60,
            ),
          ),
        ),
      ),
    );
  }
}

/// Satu partikel jatuh, parameter dari seed tetap.
class _Particle {
  const _Particle({
    required this.x0,
    required this.offset,
    required this.speed,
    required this.size,
    required this.swayAmp,
    required this.swayFreq,
    required this.phase,
    required this.rotSpeed,
    required this.colorIndex,
    required this.alpha,
  });

  final double x0; // posisi x awal 0..1
  final double offset; // geseran fase jatuh 0..1
  final double speed; // putaran jatuh per detik (kecil)
  final double size;
  final double swayAmp; // amplitudo goyangan (fraksi lebar)
  final double swayFreq;
  final double phase;
  final double rotSpeed;
  final int colorIndex;
  final double alpha;
}

class _DashboardPainter extends CustomPainter {
  _DashboardPainter({
    required this.effect,
    required this.dark,
    required this.t,
  });

  final DashboardEffect effect;
  final bool dark;
  final double t; // detik

  static final List<_Particle> _particles = _makeParticles();

  static List<_Particle> _makeParticles() {
    final rnd = math.Random(20261217);
    return List.generate(38, (_) {
      return _Particle(
        x0: rnd.nextDouble(),
        offset: rnd.nextDouble(),
        speed: 0.028 + rnd.nextDouble() * 0.035,
        size: 5 + rnd.nextDouble() * 7,
        swayAmp: 0.012 + rnd.nextDouble() * 0.03,
        swayFreq: 0.25 + rnd.nextDouble() * 0.5,
        phase: rnd.nextDouble() * math.pi * 2,
        rotSpeed: (rnd.nextDouble() - 0.5) * 2.4,
        colorIndex: rnd.nextInt(3),
        alpha: 0.55 + rnd.nextDouble() * 0.4,
      );
    });
  }

  static const _sakuraColors = [
    Color(0xFFF48FB1),
    Color(0xFFF8BBD0),
    Color(0xFFF06292),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    for (final p in _particles) {
      final yFrac = (p.offset + t * p.speed) % 1.15 - 0.075;
      final sway =
          math.sin(t * p.swayFreq * math.pi * 2 + p.phase) * p.swayAmp;
      final x = (p.x0 + sway) * size.width;
      final y = yFrac * size.height;
      if (y < -20 || y > size.height + 20) continue;
      if (effect == DashboardEffect.sakura) {
        paint.color = _sakuraColors[p.colorIndex].withValues(alpha: p.alpha);
        _drawPetal(canvas, paint, x, y, p.size, p.phase + t * p.rotSpeed);
      } else {
        paint.color = (dark ? Colors.white : const Color(0xFF90CAF9))
            .withValues(alpha: p.alpha);
        canvas.drawCircle(Offset(x, y), p.size * 0.32, paint);
      }
    }
  }

  /// Kelopak sakura: bentuk tetes dengan takik kecil di ujung.
  void _drawPetal(
      Canvas canvas, Paint paint, double x, double y, double s, double rot) {
    canvas.save();
    canvas.translate(x, y);
    canvas.rotate(rot);
    final path = Path()
      ..moveTo(0, -s)
      ..quadraticBezierTo(s * 0.75, -s * 0.35, s * 0.45, s * 0.55)
      ..quadraticBezierTo(s * 0.18, s * 0.3, 0, s * 0.55)
      ..quadraticBezierTo(-s * 0.18, s * 0.3, -s * 0.45, s * 0.55)
      ..quadraticBezierTo(-s * 0.75, -s * 0.35, 0, -s)
      ..close();
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_DashboardPainter old) =>
      old.t != t || old.effect != effect || old.dark != dark;
}

import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../theme/app_theme.dart';

class CustomPainterScreen extends StatefulWidget {
  const CustomPainterScreen({super.key});

  @override
  State<CustomPainterScreen> createState() => _CustomPainterScreenState();
}

class _CustomPainterScreenState extends State<CustomPainterScreen>
    with TickerProviderStateMixin {
  late AnimationController _waveController;
  late AnimationController _progressController;
  late AnimationController _rotateController;
  double _progress = 0.72;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    Future.delayed(const Duration(milliseconds: 300), () {
      _progressController.animateTo(_progress,
          curve: Curves.easeOutCubic);
    });
  }

  @override
  void dispose() {
    _waveController.dispose();
    _progressController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Painter',
            style: TextStyle(color: AppTheme.textPrimary, fontSize: 16)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _label('Wave animation'),
            const SizedBox(height: 16),
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: AppTheme.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.border),
              ),
              clipBehavior: Clip.hardEdge,
              child: AnimatedBuilder(
                animation: _waveController,
                builder: (_, __) => CustomPaint(
                  painter: _WavePainter(_waveController.value),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
            const SizedBox(height: 32),
            _label('Circular progress'),
            const SizedBox(height: 16),
            Center(
              child: AnimatedBuilder(
                animation: _progressController,
                builder: (_, __) => CustomPaint(
                  size: const Size(160, 160),
                  painter: _CircularProgressPainter(
                    progress: _progressController.value,
                    color: AppTheme.accent,
                  ),
                  child: SizedBox(
                    width: 160,
                    height: 160,
                    child: Center(
                      child: Text(
                        '${(_progressController.value * 100).toInt()}%',
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Wrap(
                spacing: 12,
                children: [0.25, 0.5, 0.72, 1.0].map((v) {
                  return GestureDetector(
                    onTap: () {
                      setState(() => _progress = v);
                      _progressController.animateTo(v,
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeOut);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: _progress == v
                            ? AppTheme.accent.withOpacity(0.15)
                            : AppTheme.card,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _progress == v
                              ? AppTheme.accent
                              : AppTheme.border,
                        ),
                      ),
                      child: Text(
                        '${(v * 100).toInt()}%',
                        style: TextStyle(
                          color: _progress == v
                              ? AppTheme.accent
                              : AppTheme.textSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 32),
            _label('Rotating geometric'),
            const SizedBox(height: 16),
            Center(
              child: AnimatedBuilder(
                animation: _rotateController,
                builder: (_, __) => CustomPaint(
                  size: const Size(200, 200),
                  painter: _GeometricPainter(_rotateController.value),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) => Text(
        text,
        style: const TextStyle(
          color: AppTheme.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      );
}

// ─── Wave Painter ─────────────────────────────────────────────────────────────

class _WavePainter extends CustomPainter {
  final double animValue;
  _WavePainter(this.animValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = AppTheme.accent.withOpacity(0.3)
      ..style = PaintingStyle.fill;
    final paint2 = Paint()
      ..color = AppTheme.accentAlt.withOpacity(0.25)
      ..style = PaintingStyle.fill;

    _drawWave(canvas, size, paint1, animValue, 0.6, 30);
    _drawWave(canvas, size, paint2, animValue + 0.3, 0.5, 20);
  }

  void _drawWave(Canvas canvas, Size size, Paint paint, double offset,
      double heightFactor, double amplitude) {
    final path = Path();
    final baseY = size.height * heightFactor;
    path.moveTo(0, baseY);
    for (double x = 0; x <= size.width; x++) {
      final y = baseY +
          math.sin((x / size.width * 2 * math.pi) + (offset * 2 * math.pi)) *
              amplitude;
      path.lineTo(x, y);
    }
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_WavePainter old) => old.animValue != animValue;
}

// ─── Circular Progress Painter ────────────────────────────────────────────────

class _CircularProgressPainter extends CustomPainter {
  final double progress;
  final Color color;
  _CircularProgressPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 12;

    // Track
    canvas.drawCircle(
        center,
        radius,
        Paint()
          ..color = AppTheme.border
          ..style = PaintingStyle.stroke
          ..strokeWidth = 10);

    // Progress arc
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_CircularProgressPainter old) =>
      old.progress != progress;
}

// ─── Geometric Painter ────────────────────────────────────────────────────────

class _GeometricPainter extends CustomPainter {
  final double animValue;
  _GeometricPainter(this.animValue);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final colors = [
      AppTheme.accent,
      AppTheme.accentAlt,
      const Color(0xFFFF6B6B),
      const Color(0xFF4ECDC4),
    ];

    for (int i = 0; i < 4; i++) {
      final angle = animValue * 2 * math.pi + (i * math.pi / 2);
      final r = 55.0 + i * 10;
      final paint = Paint()
        ..color = colors[i].withOpacity(0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;

      final points = List.generate(4, (j) {
        final a = angle + j * math.pi / 2;
        return Offset(
            center.dx + r * math.cos(a), center.dy + r * math.sin(a));
      });

      final path = Path()..moveTo(points[0].dx, points[0].dy);
      for (final p in points.skip(1)) {
        path.lineTo(p.dx, p.dy);
      }
      path.close();
      canvas.drawPath(path, paint);
    }

    // Center dot
    canvas.drawCircle(
        center,
        6,
        Paint()
          ..color = AppTheme.accent
          ..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(_GeometricPainter old) => old.animValue != animValue;
}

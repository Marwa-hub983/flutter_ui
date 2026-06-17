import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class LoadersScreen extends StatefulWidget {
  const LoadersScreen({super.key});

  @override
  State<LoadersScreen> createState() => _LoadersScreenState();
}

class _LoadersScreenState extends State<LoadersScreen>
    with TickerProviderStateMixin {
  late AnimationController _shimmerController;
  late AnimationController _pulseController;
  late AnimationController _dotController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    _dotController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    _pulseController.dispose();
    _dotController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Loaders & Skeletons',
            style: TextStyle(color: AppTheme.textPrimary, fontSize: 16)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _label('Skeleton shimmer'),
            const SizedBox(height: 16),
            _buildSkeletonCard(),
            const SizedBox(height: 32),
            _label('Pulse loader'),
            const SizedBox(height: 16),
            Center(child: _buildPulseLoader()),
            const SizedBox(height: 32),
            _label('Dot loader'),
            const SizedBox(height: 16),
            Center(child: _buildDotLoader()),
            const SizedBox(height: 32),
            _label('Spinners'),
            const SizedBox(height: 16),
            _buildSpinners(),
            const SizedBox(height: 32),
            _label('Progress bar'),
            const SizedBox(height: 16),
            _buildAnimatedProgressBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildSkeletonCard() {
    return AnimatedBuilder(
      animation: _shimmerController,
      builder: (_, __) {
        final shimmerGradient = LinearGradient(
          colors: [
            AppTheme.border,
            AppTheme.surface,
            AppTheme.border,
          ],
          stops: const [0.0, 0.5, 1.0],
          begin: Alignment(-1.0 + _shimmerController.value * 3, 0),
          end: Alignment(1.0 + _shimmerController.value * 3, 0),
        );

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.card,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.border),
          ),
          child: Row(
            children: [
              ShaderMask(
                shaderCallback: (bounds) =>
                    shimmerGradient.createShader(bounds),
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShaderMask(
                      shaderCallback: (b) =>
                          shimmerGradient.createShader(b),
                      child: Container(
                        height: 14,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ShaderMask(
                      shaderCallback: (b) =>
                          shimmerGradient.createShader(b),
                      child: Container(
                        height: 12,
                        width: 140,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPulseLoader() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (_, __) {
        final size = 60.0 + _pulseController.value * 20;
        final opacity = 1.0 - _pulseController.value * 0.4;
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.accent.withOpacity(opacity * 0.2),
              ),
            ),
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.accent,
              ),
              child: const Icon(Icons.notifications_rounded,
                  color: Colors.black, size: 22),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDotLoader() {
    return AnimatedBuilder(
      animation: _dotController,
      builder: (_, __) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final delay = i * 0.33;
            final value = (_dotController.value - delay).clamp(0.0, 1.0);
            final bounce = value < 0.5 ? value * 2 : 2 - value * 2;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Transform.translate(
                offset: Offset(0, -12 * bounce),
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.accent.withOpacity(0.5 + bounce * 0.5),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildSpinners() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const CircularProgressIndicator(
          color: AppTheme.accent,
          strokeWidth: 3,
        ),
        CircularProgressIndicator(
          color: AppTheme.accentAlt,
          strokeWidth: 6,
          backgroundColor: AppTheme.accentAlt.withOpacity(0.15),
        ),
        const SizedBox(
          width: 40,
          height: 40,
          child: CircularProgressIndicator(
            color: Color(0xFFFF6B6B),
            strokeWidth: 3,
            value: 0.7,
          ),
        ),
      ],
    );
  }

  Widget _buildAnimatedProgressBar() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 0.75),
      duration: const Duration(milliseconds: 1500),
      curve: Curves.easeOutCubic,
      builder: (_, value, __) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Loading assets...',
                    style: TextStyle(
                        color: AppTheme.textSecondary, fontSize: 12)),
                Text('${(value * 100).toInt()}%',
                    style: const TextStyle(
                        color: AppTheme.accent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: value,
                backgroundColor: AppTheme.border,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(AppTheme.accent),
                minHeight: 8,
              ),
            ),
          ],
        );
      },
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

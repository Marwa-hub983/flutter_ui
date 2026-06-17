import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AnimatedButtonsScreen extends StatefulWidget {
  const AnimatedButtonsScreen({super.key});

  @override
  State<AnimatedButtonsScreen> createState() => _AnimatedButtonsScreenState();
}

class _AnimatedButtonsScreenState extends State<AnimatedButtonsScreen> {
  bool _isLoading = false;
  bool _isLiked = false;
  bool _isPressed = false;
  double _sliderValue = 0.6;

  Future<void> _triggerLoad() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animated Buttons',
            style: TextStyle(color: AppTheme.textPrimary, fontSize: 16)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionLabel('Scale on press'),
            const SizedBox(height: 16),
            Center(
              child: GestureDetector(
                onTapDown: (_) => setState(() => _isPressed = true),
                onTapUp: (_) => setState(() => _isPressed = false),
                onTapCancel: () => setState(() => _isPressed = false),
                child: AnimatedScale(
                  scale: _isPressed ? 0.92 : 1.0,
                  duration: const Duration(milliseconds: 120),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 16),
                    decoration: BoxDecoration(
                      color: AppTheme.accent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      'Press me',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 36),
            _sectionLabel('Loading state'),
            const SizedBox(height: 16),
            Center(
              child: GestureDetector(
                onTap: _isLoading ? null : _triggerLoad,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  width: _isLoading ? 56 : 200,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppTheme.accentAlt,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Center(
                    child: _isLoading
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : const Text(
                            'Tap to load',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 36),
            _sectionLabel('Like button'),
            const SizedBox(height: 16),
            Center(
              child: GestureDetector(
                onTap: () => setState(() => _isLiked = !_isLiked),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14),
                  decoration: BoxDecoration(
                    color: _isLiked
                        ? const Color(0xFFFF6B6B).withOpacity(0.15)
                        : AppTheme.card,
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(
                      color: _isLiked
                          ? const Color(0xFFFF6B6B)
                          : AppTheme.border,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        transitionBuilder: (child, anim) => ScaleTransition(
                          scale: anim,
                          child: child,
                        ),
                        child: Icon(
                          _isLiked
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          key: ValueKey(_isLiked),
                          color: _isLiked
                              ? const Color(0xFFFF6B6B)
                              : AppTheme.textSecondary,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _isLiked ? 'Liked!' : 'Like',
                        style: TextStyle(
                          color: _isLiked
                              ? const Color(0xFFFF6B6B)
                              : AppTheme.textSecondary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 36),
            _sectionLabel('Animated slider'),
            const SizedBox(height: 16),
            Column(
              children: [
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppTheme.accent,
                    inactiveTrackColor: AppTheme.border,
                    thumbColor: AppTheme.accent,
                    overlayColor: AppTheme.accent.withOpacity(0.2),
                    trackHeight: 4,
                  ),
                  child: Slider(
                    value: _sliderValue,
                    onChanged: (v) => setState(() => _sliderValue = v),
                  ),
                ),
                const SizedBox(height: 12),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  height: 8,
                  width: MediaQuery.of(context).size.width * _sliderValue * 0.7,
                  decoration: BoxDecoration(
                    color: AppTheme.accent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 36),
            _sectionLabel('Morphing FAB'),
            const SizedBox(height: 16),
            _MorphingFab(),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) => Text(
        text,
        style: const TextStyle(
          color: AppTheme.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      );
}

class _MorphingFab extends StatefulWidget {
  @override
  State<_MorphingFab> createState() => _MorphingFabState();
}

class _MorphingFabState extends State<_MorphingFab> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () => setState(() => _expanded = !_expanded),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOutCubic,
          width: _expanded ? 200 : 56,
          height: 56,
          decoration: BoxDecoration(
            color: const Color(0xFF4ECDC4),
            borderRadius: BorderRadius.circular(28),
          ),
          child: _expanded
              ? const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_rounded, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text('Done!',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15)),
                  ],
                )
              : const Icon(Icons.add_rounded, color: Colors.white, size: 28),
        ),
      ),
    );
  }
}

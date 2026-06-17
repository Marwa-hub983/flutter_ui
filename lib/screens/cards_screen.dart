import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CardsScreen extends StatefulWidget {
  const CardsScreen({super.key});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  bool _isFlipped = false;
  bool _isExpanded = false;
  final List<String> _items = ['Design', 'Flutter', 'Firebase', 'Dart', 'UI Kit'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cards & Microinteractions',
            style: TextStyle(color: AppTheme.textPrimary, fontSize: 16)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _label('Flip card'),
            const SizedBox(height: 16),
            Center(child: _buildFlipCard()),
            const SizedBox(height: 32),
            _label('Expandable card'),
            const SizedBox(height: 16),
            _buildExpandableCard(),
            const SizedBox(height: 32),
            _label('Swipe to dismiss'),
            const SizedBox(height: 16),
            ..._items.map((item) => _buildDismissibleItem(item)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildFlipCard() {
    return GestureDetector(
      onTap: () => setState(() => _isFlipped = !_isFlipped),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (child, anim) {
          final rotate = Tween(begin: math_pi, end: 0.0).animate(anim);
          return AnimatedBuilder(
            animation: rotate,
            child: child,
            builder: (_, child) {
              final isUnder = (child?.key == const ValueKey('back'));
              var tilt = rotate.value;
              if (isUnder) tilt = tilt + 3.14159;
              return Transform(
                transform: Matrix4.rotationY(tilt),
                alignment: Alignment.center,
                child: child,
              );
            },
          );
        },
        layoutBuilder: (current, prev) =>
            Stack(children: [...prev, if (current != null) current]),
        child: _isFlipped
            ? Container(
                key: const ValueKey('back'),
                width: 220,
                height: 130,
                decoration: BoxDecoration(
                  color: AppTheme.accentAlt,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text('Back side 🎉',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 16)),
                ),
              )
            : Container(
                key: const ValueKey('front'),
                width: 220,
                height: 130,
                decoration: BoxDecoration(
                  color: AppTheme.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.border),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.touch_app_rounded,
                          color: AppTheme.textSecondary, size: 28),
                      SizedBox(height: 8),
                      Text('Tap to flip',
                          style: TextStyle(
                              color: AppTheme.textSecondary, fontSize: 14)),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildExpandableCard() {
    return GestureDetector(
      onTap: () => setState(() => _isExpanded = !_isExpanded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.info_outline_rounded,
                      color: Color(0xFF4ECDC4), size: 22),
                  const SizedBox(width: 12),
                  const Text('About this project',
                      style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600)),
                  const Spacer(),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.5 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: const Icon(Icons.keyboard_arrow_down_rounded,
                        color: AppTheme.textSecondary),
                  ),
                ],
              ),
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(color: AppTheme.border, height: 1),
                    const SizedBox(height: 14),
                    const Text(
                      'This Flutter UI Kit showcases animations, custom painters, page transitions, and interactive components — built to demonstrate production-quality mobile development.',
                      style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 13,
                          height: 1.6),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: ['Flutter', 'Dart', 'Animations', 'CustomPaint']
                          .map((t) => Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color:
                                      const Color(0xFF4ECDC4).withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                      color: const Color(0xFF4ECDC4)
                                          .withOpacity(0.3)),
                                ),
                                child: Text(t,
                                    style: const TextStyle(
                                        color: Color(0xFF4ECDC4), fontSize: 11)),
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
              crossFadeState: _isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDismissibleItem(String item) {
    return Dismissible(
      key: Key(item),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFFF6B6B).withOpacity(0.15),
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete_outline_rounded,
            color: Color(0xFFFF6B6B), size: 22),
      ),
      onDismissed: (_) => setState(() => _items.remove(item)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.border),
        ),
        child: Row(
          children: [
            const Icon(Icons.drag_handle_rounded,
                color: AppTheme.textSecondary, size: 20),
            const SizedBox(width: 14),
            Text(item,
                style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500)),
            const Spacer(),
            const Icon(Icons.chevron_left_rounded,
                color: AppTheme.textSecondary, size: 16),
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

// ignore: constant_identifier_names
const math_pi = 3.14159265358979;

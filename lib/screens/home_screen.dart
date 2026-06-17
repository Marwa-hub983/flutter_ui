import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/component_item.dart';
import '../screens/animated_buttons_screen.dart';
import '../screens/custom_painter_screen.dart';
import '../screens/page_transitions_screen.dart';
import '../screens/cards_screen.dart';
import '../screens/loaders_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<ComponentItem> _components = [
    ComponentItem(
      title: 'Animated Buttons',
      subtitle: 'Scale, loading & ripple effects',
      icon: Icons.touch_app_rounded,
      color: AppTheme.accent,
      builder: () => const AnimatedButtonsScreen(),
    ),
    ComponentItem(
      title: 'Custom Painter',
      subtitle: 'Waves, arcs & canvas drawing',
      icon: Icons.brush_rounded,
      color: Color(0xFF7C6FFF),
      builder: () => const CustomPainterScreen(),
    ),
    ComponentItem(
      title: 'Page Transitions',
      subtitle: 'Hero, slide, fade & scale',
      icon: Icons.swap_horiz_rounded,
      color: Color(0xFFFF6B6B),
      builder: () => const PageTransitionsScreen(),
    ),
    ComponentItem(
      title: 'Cards & Microinteractions',
      subtitle: 'Flip, expand & swipe',
      icon: Icons.style_rounded,
      color: Color(0xFF4ECDC4),
      builder: () => const CardsScreen(),
    ),
    ComponentItem(
      title: 'Loaders & Skeletons',
      subtitle: 'Shimmer, pulse & spinners',
      icon: Icons.hourglass_top_rounded,
      color: Color(0xFFFFB347),
      builder: () => const LoadersScreen(),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildComponentCard(index),
                  childCount: _components.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.accent.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.accent.withOpacity(0.3)),
            ),
            child: Text(
              '✦ Flutter UI Kit',
              style: TextStyle(
                color: AppTheme.accent,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Component\nShowcase',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 36,
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            '5 interactive demos · animations · custom UI',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComponentCard(int index) {
    final item = _components[index];
    final delay = index * 0.15;
    final animation = CurvedAnimation(
      parent: _controller,
      curve: Interval(delay, delay + 0.5, curve: Curves.easeOutCubic),
    );

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, 40 * (1 - animation.value)),
        child: Opacity(opacity: animation.value, child: child),
      ),
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => item.builder(),
            transitionsBuilder: (_, anim, __, child) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween(
                  begin: const Offset(0, 0.05),
                  end: Offset.zero,
                ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
                child: child,
              ),
            ),
          ),
        ),
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.card,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.border),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: item.color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(item.icon, color: item.color, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.subtitle,
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded,
                  color: AppTheme.textSecondary, size: 14),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PageTransitionsScreen extends StatelessWidget {
  const PageTransitionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page Transitions',
            style: TextStyle(color: AppTheme.textPrimary, fontSize: 16)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tap any card to see the transition',
              style: TextStyle(color: AppTheme.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 24),
            _TransitionCard(
              label: 'Slide up',
              color: AppTheme.accent,
              icon: Icons.arrow_upward_rounded,
              route: _buildRoute(
                const _DemoPage(title: 'Slide Up', color: AppTheme.accent),
                (child, anim) => SlideTransition(
                  position: Tween(
                          begin: const Offset(0, 1), end: Offset.zero)
                      .animate(CurvedAnimation(
                          parent: anim, curve: Curves.easeOutCubic)),
                  child: child,
                ),
              ),
            ),
            const SizedBox(height: 14),
            _TransitionCard(
              label: 'Fade',
              color: const Color(0xFF7C6FFF),
              icon: Icons.blur_on_rounded,
              route: _buildRoute(
                const _DemoPage(
                    title: 'Fade', color: Color(0xFF7C6FFF)),
                (child, anim) =>
                    FadeTransition(opacity: anim, child: child),
              ),
            ),
            const SizedBox(height: 14),
            _TransitionCard(
              label: 'Scale',
              color: const Color(0xFFFF6B6B),
              icon: Icons.zoom_out_map_rounded,
              route: _buildRoute(
                const _DemoPage(
                    title: 'Scale', color: Color(0xFFFF6B6B)),
                (child, anim) => ScaleTransition(
                  scale: CurvedAnimation(
                      parent: anim, curve: Curves.easeOutBack),
                  child: FadeTransition(opacity: anim, child: child),
                ),
              ),
            ),
            const SizedBox(height: 14),
            _HeroCard(),
          ],
        ),
      ),
    );
  }

  Route _buildRoute(
      Widget page,
      Widget Function(Widget child, Animation<double> anim) transitionFn) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionDuration: const Duration(milliseconds: 400),
      transitionsBuilder: (_, anim, __, child) => transitionFn(child, anim),
    );
  }
}

class _TransitionCard extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;
  final Route route;

  const _TransitionCard({
    required this.label,
    required this.color,
    required this.icon,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, route),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 16),
            Text(label,
                style: TextStyle(
                    color: color,
                    fontSize: 15,
                    fontWeight: FontWeight.w600)),
            const Spacer(),
            Icon(Icons.arrow_forward_ios_rounded, color: color, size: 14),
          ],
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const _HeroDetailPage()),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF4ECDC4).withOpacity(0.1),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: const Color(0xFF4ECDC4).withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Hero(
              tag: 'hero-box',
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF4ECDC4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.star_rounded,
                    color: Colors.white, size: 24),
              ),
            ),
            const SizedBox(width: 16),
            const Text('Hero animation',
                style: TextStyle(
                    color: Color(0xFF4ECDC4),
                    fontSize: 15,
                    fontWeight: FontWeight.w600)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios_rounded,
                color: Color(0xFF4ECDC4), size: 14),
          ],
        ),
      ),
    );
  }
}

class _DemoPage extends StatelessWidget {
  final String title;
  final Color color;

  const _DemoPage({required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color.withOpacity(0.08),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(title,
            style: TextStyle(color: color, fontSize: 16)),
        iconTheme: IconThemeData(color: color),
      ),
      body: Center(
        child: Text('$title transition',
            style: TextStyle(
                color: color, fontSize: 22, fontWeight: FontWeight.w700)),
      ),
    );
  }
}

class _HeroDetailPage extends StatelessWidget {
  const _HeroDetailPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hero Detail',
            style: TextStyle(color: AppTheme.textPrimary, fontSize: 16)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: 'hero-box',
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: const Color(0xFF4ECDC4),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: const Icon(Icons.star_rounded,
                    color: Colors.white, size: 64),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Hero flew here!',
                style: TextStyle(
                    color: Color(0xFF4ECDC4),
                    fontSize: 20,
                    fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

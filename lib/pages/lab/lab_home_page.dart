import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../constants/theme.dart';
import '../../components/back_button.dart';

/// Lab home page displaying grid of effect cards
class LabHomePage extends StatelessWidget {
  const LabHomePage({super.key});

  static const _effects = [
    _EffectData(
      icon: '▓',
      title: 'Matrix Rain',
      description: 'Classic falling characters effect',
      route: '/lab/matrix',
      accentColor: AppColors.accentGreen,
    ),
    _EffectData(
      icon: '▌',
      title: 'Terminal Typing',
      description: 'Typewriter effect with commands',
      route: '/lab/typing',
      accentColor: AppColors.accentBlue,
    ),
    _EffectData(
      icon: '█',
      title: 'Glitch Effect',
      description: 'Cyberpunk text distortion',
      route: '/lab/glitch',
      accentColor: AppColors.accentRed,
    ),
    _EffectData(
      icon: '◉',
      title: 'Retro CRT',
      description: 'Old school monitor vibes',
      route: '/lab/retro',
      accentColor: AppColors.accentGold,
    ),
    _EffectData(
      icon: '◈',
      title: 'Particles',
      description: 'Floating particle system',
      route: '/lab/particles',
      accentColor: AppColors.accentPurple,
    ),
    _EffectData(
      icon: '◐',
      title: 'Gradient Wave',
      description: 'Smooth color transitions',
      route: '/lab/gradient',
      accentColor: AppColors.accentTeal,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.terminalBg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth <= 600;
          final crossAxisCount = constraints.maxWidth > 900
              ? 3
              : (isMobile ? 1 : 2);
          final horizontalPadding = isMobile ? 20.0 : 40.0;

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 40,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TerminalBackButton(customRoute: '/', label: '< home'),
                    const SizedBox(height: 30),
                    Row(
                      children: const [
                        Text(
                          '◈',
                          style: TextStyle(
                            color: AppColors.accentPurple,
                            fontSize: 24,
                          ),
                        ),
                        SizedBox(width: 12),
                        Text(
                          'EFFECTS LAB',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 3,
                            color: AppColors.primaryText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Explore cool visual effects built with Flutter Web',
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 40),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        childAspectRatio: 1.5,
                      ),
                      itemCount: _effects.length,
                      itemBuilder: (context, index) {
                        final effect = _effects[index];
                        return _EffectCard(effect: effect);
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EffectData {
  final String icon;
  final String title;
  final String description;
  final String route;
  final Color accentColor;

  const _EffectData({
    required this.icon,
    required this.title,
    required this.description,
    required this.route,
    required this.accentColor,
  });
}

class _EffectCard extends StatefulWidget {
  final _EffectData effect;

  const _EffectCard({required this.effect});

  @override
  State<_EffectCard> createState() => _EffectCardState();
}

class _EffectCardState extends State<_EffectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final effect = widget.effect;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => context.go(effect.route),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.terminalBgLight,
            border: Border.all(
              color: _isHovered ? effect.accentColor : AppColors.terminalBorder,
              width: _isHovered ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          transform: _isHovered
              ? (Matrix4.identity()
                  ..setEntry(0, 0, 1.02)
                  ..setEntry(1, 1, 1.02)
                  ..setEntry(2, 2, 1.02))
              : Matrix4.identity(),
          transformAlignment: Alignment.center,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 50,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: effect.accentColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  effect.icon,
                  style: TextStyle(fontSize: 28, color: effect.accentColor),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                effect.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: _isHovered
                      ? effect.accentColor
                      : AppColors.primaryText,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                effect.description,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

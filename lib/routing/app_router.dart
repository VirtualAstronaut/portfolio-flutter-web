import 'package:go_router/go_router.dart';
import '../pages/home_page.dart';
import '../pages/lab/lab_home_page.dart';
import '../pages/lab/matrix_effect_page.dart';
import '../pages/lab/typing_effect_page.dart';
import '../pages/lab/glitch_effect_page.dart';
import '../pages/lab/retro_effect_page.dart';
import '../pages/lab/particles_effect_page.dart';
import '../pages/lab/gradient_effect_page.dart';

/// Application router configuration using go_router
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage()),
    GoRoute(path: '/lab', builder: (context, state) => const LabHomePage()),
    GoRoute(
      path: '/lab/matrix',
      builder: (context, state) => const MatrixEffectPage(),
    ),
    GoRoute(
      path: '/lab/typing',
      builder: (context, state) => const TypingEffectPage(),
    ),
    GoRoute(
      path: '/lab/glitch',
      builder: (context, state) => const GlitchEffectPage(),
    ),
    GoRoute(
      path: '/lab/retro',
      builder: (context, state) => const RetroEffectPage(),
    ),
    GoRoute(
      path: '/lab/particles',
      builder: (context, state) => const ParticlesEffectPage(),
    ),
    GoRoute(
      path: '/lab/gradient',
      builder: (context, state) => const GradientEffectPage(),
    ),
  ],
);

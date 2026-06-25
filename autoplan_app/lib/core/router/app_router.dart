import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/data/auth_repository.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/crud/groupes/presentation/groupes_screen.dart';
import '../../features/crud/enseignants/presentation/enseignants_screen.dart';
import '../../features/crud/salles/presentation/salles_screen.dart';
import '../../features/crud/matieres/presentation/matieres_screen.dart';
import '../../features/solver/presentation/solver_screen.dart';
import '../../features/planning/presentation/planning_screen.dart';

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(Ref ref) {
  final authState = ref.watch(authRepositoryProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isAuthenticated = authState.isAuthenticated;
      final isGoingToLogin = state.uri.path == '/login';

      if (!isAuthenticated && !isGoingToLogin) return '/login';
      if (isAuthenticated && isGoingToLogin) return '/dashboard';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/groupes',
        builder: (context, state) => const GroupesScreen(),
      ),
      GoRoute(
        path: '/enseignants',
        builder: (context, state) => const EnseignantsScreen(),
      ),
      GoRoute(
        path: '/salles',
        builder: (context, state) => const SallesScreen(),
      ),
      GoRoute(
        path: '/matieres',
        builder: (context, state) => const MatieresScreen(),
      ),
      GoRoute(
        path: '/solver',
        builder: (context, state) => const SolverScreen(),
      ),
      GoRoute(
        path: '/planning',
        builder: (context, state) {
          final planningId = state.extra as String?;
          return PlanningScreen(planningId: planningId);
        },
      ),
    ],
  );
}

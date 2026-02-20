import 'package:finance_ui/core/routing/app_route.dart';
import 'package:finance_ui/features/on_boarding_screen/auth/login_screen.dart';
import 'package:finance_ui/features/on_boarding_screen/on_boarding_screen.dart';
import 'package:go_router/go_router.dart';

class RouterGeneratorConfig {
  static GoRouter goRouter = GoRouter(
    routes: [
      GoRoute(
      path: '/', // The root path must exist
      redirect: (context, state) => AppRoute.onBpardingScreen, // Redirect to onboarding
    ),
      GoRoute(
        path: AppRoute.onBpardingScreen,
        name: AppRoute.onBpardingScreen,
        builder: (context, state) => const OnBoardingScreen(),
      ),
      GoRoute(
        path: AppRoute.logingScreen,
        name: AppRoute.logingScreen,
        builder: (context, state) => const LoginScreen(),
      ),
    ],
  );
}

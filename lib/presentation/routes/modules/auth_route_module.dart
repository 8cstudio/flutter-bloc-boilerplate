import 'package:go_router/go_router.dart';
import 'package:my_bloc_app/presentation/routes/app_routes.dart';
import 'package:my_bloc_app/presentation/screens/auth/sign_in_screen.dart';
import 'package:my_bloc_app/presentation/screens/auth/sign_up_screen.dart';
import 'package:my_bloc_app/presentation/screens/splash/splash_screen.dart';

List<RouteBase> get authRouteModule => [
      GoRoute(
        name: AppRoute.splash.name,
        path: AppRoute.splash.path,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        name: AppRoute.signIn.name,
        path: AppRoute.signIn.path,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        name: AppRoute.signUp.name,
        path: AppRoute.signUp.path,
        builder: (context, state) => const SignUpScreen(),
      ),
    ];

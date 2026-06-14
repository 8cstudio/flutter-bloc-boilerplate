import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_bloc_app/presentation/blocs/auth/auth_bloc.dart';
import 'package:my_bloc_app/presentation/blocs/auth/auth_state.dart';
import 'package:my_bloc_app/presentation/routes/app_routes.dart';
import 'package:my_bloc_app/presentation/routes/modules/app_route_module.dart';
import 'package:my_bloc_app/presentation/routes/modules/auth_route_module.dart';

class AppRouter {
  static GoRouter createRouter() {
    return GoRouter(
      initialLocation: AppRoute.splash.path,
      redirect: (context, state) {
        final authState = context.read<AuthBloc>().state;
        final currentRoute = AppRoute.fromPath(state.matchedLocation);

        if (currentRoute == null) {
          return AppRoute.signIn.path;
        }

        if (authState is AuthAuthenticated &&
            (currentRoute.isAuthRoute || currentRoute == AppRoute.splash)) {
          return AppRoute.home.path;
        }

        if (authState is AuthUnauthenticated &&
            !currentRoute.isPublicRoute) {
          return AppRoute.signIn.path;
        }

        return null;
      },
      routes: [
        ...authRouteModule,
        ...appRouteModule,
      ],
    );
  }
}

late final GoRouter appRouter;

void initializeRouter() {
  appRouter = AppRouter.createRouter();
}

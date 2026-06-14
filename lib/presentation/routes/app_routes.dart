/// Central route registry — single source of truth for all paths and names.
///
/// Add new routes here first, then register them in a route module under
/// [presentation/routes/modules/].
enum AppRoute {
  splash(path: '/', name: 'splash'),
  signIn(path: '/sign-in', name: 'signIn'),
  signUp(path: '/sign-up', name: 'signUp'),
  home(path: '/home', name: 'home'),
  profile(path: '/profile', name: 'profile');

  const AppRoute({required this.path, required this.name});

  final String path;
  final String name;

  static AppRoute? fromPath(String path) {
    for (final route in AppRoute.values) {
      if (route.path == path) {
        return route;
      }
    }
    return null;
  }

  static const authRoutes = {signIn, signUp};
  static const publicRoutes = {splash, signIn, signUp};

  bool get isAuthRoute => authRoutes.contains(this);
  bool get isPublicRoute => publicRoutes.contains(this);
}

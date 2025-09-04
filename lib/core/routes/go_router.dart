import 'package:go_router/go_router.dart';
import 'package:moments_app/core/routes/routes.dart';
import 'package:moments_app/modules/auth/submodules/signin/signin_view.dart';
import 'package:moments_app/modules/auth/splash_view.dart';
import 'package:moments_app/modules/home/home_view.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
        name: Routes.root,
        path: Routes.root,
        builder: (context, state) => const SplashView()),
    GoRoute(
        path: Routes.login, builder: (context, state) => const SignInView()),
    GoRoute(path: Routes.home, builder: (context, state) => const HomeView()),
  ],
);

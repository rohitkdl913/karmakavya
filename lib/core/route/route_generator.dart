import 'package:go_router/go_router.dart';
import 'package:karmakavya/core/app/di.dart';
import 'package:karmakavya/core/app/enum.dart';
import 'package:karmakavya/core/route/route_config.dart';
import 'package:karmakavya/features/auth/presentation/login/screen/login_screen.dart';
import 'package:karmakavya/features/auth/presentation/user_setup/user_setup_screen.dart';
import 'package:karmakavya/features/chat/presentation/screen/chat_screen.dart';
import 'package:karmakavya/features/explore/presentation/screen/explore_screen.dart';
import 'package:karmakavya/features/home/presentation/screen/home.dart';
import 'package:karmakavya/features/main/presentation/screen/main.dart';
import 'package:karmakavya/features/onboarding/presentation/screen/onboarding.dart';
import 'package:karmakavya/features/panchanga/presentation/screen/panchanga_screen.dart';
import 'package:karmakavya/features/search/presentation/screen/search_screen.dart';
import 'package:karmakavya/features/settings/presentation/screen/settings_screen.dart';

final router = GoRouter(
  initialLocation: RouteConfig.onboarding,
  refreshListenable: authStateNotifier,
  routes: [
    GoRoute(
      path: RouteConfig.onboarding,
      name: RouteName.onboarding,
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: RouteConfig.auth,
      builder: (context, state) => const LoginScreen(),
      routes: [
        GoRoute(
          path: 'setup',
          name: RouteName.userSetup,
          builder: (context, state) => const UserProfileSetupScreen(),
        ),
      ],
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainScreen(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteConfig.home,
              name: RouteName.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteConfig.explore,
              name: RouteName.explore,
              builder: (context, state) => const ExploreScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteConfig.panchanga,
              name: RouteName.panchanga,
              builder: (context, state) => const PanchangaScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteConfig.chat,
              name: RouteName.chat,
              builder: (context, state) => const ChatScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteConfig.settings,
              name: RouteName.settings,
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: RouteConfig.search,
      name: RouteName.search,
      builder: (context, state) => const SearchScreen(),
    ),
  ],
  redirect: (context, state) {
    final auth = authStateNotifier.authStatus;
    final route = state.matchedLocation;

    if (auth == AuthStatus.unauthenticated) {
      if (!route.startsWith(RouteConfig.auth)) return RouteConfig.auth;
    }

    if (auth == AuthStatus.authenticated) {
      if (route.startsWith(RouteConfig.auth))
        return state.namedLocation(RouteName.home);
    }

    return null;
  },
);

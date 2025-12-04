import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/home/home_screen.dart';
import '../../features/manga_details/presentation/manga_details_screen.dart';
import '../../features/home/presentation/search_screen.dart';
import '../../features/reader/presentation/reader_screen.dart';
import '../../features/main_wrapper_screen.dart';
import '../../features/library/presentation/library_screen.dart';
import '../../features/library/presentation/tag_manga_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/favorites/presentation/favorites_screen.dart';
import '../../features/download/presentation/downloads_screen.dart';

part 'app_router.g.dart';

// Keep navigator keys outside the provider to persist across rebuilds
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorAKey = GlobalKey<NavigatorState>(debugLabel: 'shellA');
final _shellNavigatorBKey = GlobalKey<NavigatorState>(debugLabel: 'shellB');
final _shellNavigatorCKey = GlobalKey<NavigatorState>(debugLabel: 'shellC');
final _shellNavigatorDKey = GlobalKey<NavigatorState>(debugLabel: 'shellD');

class AuthNotifier extends ChangeNotifier {
  final Ref ref;

  AuthNotifier(this.ref) {
    ref.listen(authControllerProvider, (previous, next) {
      notifyListeners();
    });
  }
}

@riverpod
GoRouter router(RouterRef ref) {
  final authNotifier = AuthNotifier(ref);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    refreshListenable: authNotifier,
    redirect: (context, state) {
      final authState = ref.read(authControllerProvider);
      final isLoading = authState.isLoading;
      final isAuthenticated = authState.valueOrNull != null;

      final isLogin = state.matchedLocation == '/login';
      final isRegister = state.matchedLocation == '/register';

      // Wait for auth state to load before redirecting
      if (isLoading) return null;

      // If authenticated and on auth pages, redirect to home
      if (isAuthenticated && (isLogin || isRegister)) {
        return '/';
      }

      return null;
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainWrapperScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: _shellNavigatorAKey,
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _shellNavigatorBKey,
            routes: [
              GoRoute(
                path: '/library',
                builder: (context, state) => const LibraryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _shellNavigatorCKey,
            routes: [
              GoRoute(
                path: '/favorites',
                builder: (context, state) => const FavoritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _shellNavigatorDKey,
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/manga/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return MangaDetailsScreen(mangaId: id);
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/search',
        builder: (context, state) {
          final query = state.uri.queryParameters['q'] ?? '';
          return SearchScreen(query: query);
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/downloads',
        builder: (context, state) => const DownloadsScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/tag/:tag',
        builder: (context, state) {
          final tag = state.pathParameters['tag']!;
          return TagMangaScreen(tag: tag);
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/read/:mangaId/:chapterId',
        builder: (context, state) {
          final mangaId = int.parse(state.pathParameters['mangaId']!);
          final chapterId = int.parse(state.pathParameters['chapterId']!);
          return ReaderScreen(mangaId: mangaId, chapterId: chapterId);
        },
      ),
    ],
  );
}

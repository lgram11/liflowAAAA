import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/theme.dart';
import 'features/tasks.dart';
import 'features/today.dart';
import 'l10n/app_localizations.dart';

final _router = GoRouter(routes: [
  StatefulShellRoute.indexedStack(
    builder: (context, state, shell) {
      final l = AppLocalizations.of(context)!;
      return Scaffold(
        body: shell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: shell.currentIndex,
          onDestinationSelected: shell.goBranch,
          destinations: [
            NavigationDestination(
                icon: const Icon(Icons.wb_twilight), label: l.today),
            NavigationDestination(
                icon: const Icon(Icons.checklist), label: l.tasks),
          ],
        ),
      );
    },
    branches: [
      StatefulShellBranch(routes: [
        GoRoute(path: '/', builder: (_, __) => const TodayScreen()),
      ]),
      StatefulShellBranch(routes: [
        GoRoute(path: '/tasks', builder: (_, __) => const TasksScreen()),
      ]),
    ],
  ),
]);

void main() => runApp(ProviderScope(
      child: MaterialApp.router(
        title: 'LIFLOW',
        theme: liflowTheme(Brightness.light),
        darkTheme: liflowTheme(Brightness.dark),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: _router,
      ),
    ));

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/theme/app_theme.dart';
import 'core/di/injection_container.dart' as di;
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/pages/splash_screen.dart';
import 'features/auth/presentation/pages/login_screen.dart';
import 'features/auth/presentation/pages/register_screen.dart';
import 'features/auth/presentation/pages/profile_screen.dart';
import 'features/groups/presentation/bloc/groups_bloc.dart';
import 'features/groups/presentation/pages/groups_list_screen.dart';
import 'features/groups/presentation/pages/group_details_screen.dart';
import 'features/groups/presentation/pages/create_group_screen.dart';
import 'features/savings/presentation/bloc/savings_bloc.dart';
import 'features/savings/presentation/pages/savings_dashboard_screen.dart';
import 'features/savings/presentation/pages/contribution_screen.dart';
import 'features/savings/presentation/pages/contribution_history_screen.dart';
import 'features/loans/presentation/bloc/loans_bloc.dart';
import 'features/loans/presentation/pages/loans_dashboard_screen.dart';
import 'features/loans/presentation/pages/loan_request_screen.dart';
import 'features/loans/presentation/pages/loan_details_screen.dart';
import 'main_screen.dart';
import 'dashboard_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) => di.sl<AuthBloc>(),
        ),
        BlocProvider<GroupsBloc>(
          create: (context) => di.sl<GroupsBloc>(),
        ),
        BlocProvider<SavingsBloc>(
          create: (context) => di.sl<SavingsBloc>(),
        ),
        BlocProvider<LoansBloc>(
          create: (context) => di.sl<LoansBloc>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Digital Tontine - Community Fund',
        theme: AppTheme.darkTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        routerConfig: _router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }

  static final GoRouter _router = GoRouter(
    initialLocation: '/splash',
    routes: [
      // Splash and Auth Routes
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      
      // Main App Routes
      ShellRoute(
        builder: (context, state, child) => MainScreen(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/groups',
            builder: (context, state) => const GroupsListScreen(),
            routes: [
              GoRoute(
                path: 'create',
                builder: (context, state) => const CreateGroupScreen(),
              ),
              GoRoute(
                path: ':groupId',
                builder: (context, state) {
                  final groupId = state.pathParameters['groupId']!;
                  // For now, we'll navigate using the group object from the list
                  // This route is kept for URL navigation support
                  return const GroupsListScreen();
                },
              ),
            ],
          ),
          GoRoute(
            path: '/savings',
            builder: (context, state) => const SavingsDashboardScreen(),
            routes: [
              GoRoute(
                path: 'contribute',
                builder: (context, state) => const ContributionScreen(),
              ),
              GoRoute(
                path: 'history',
                builder: (context, state) => const ContributionHistoryScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/loans',
            builder: (context, state) => const LoansDashboardScreen(),
            routes: [
              GoRoute(
                path: 'request',
                builder: (context, state) => const LoanRequestScreen(),
              ),
              GoRoute(
                path: ':loanId',
                builder: (context, state) {
                  final loanId = state.pathParameters['loanId']!;
                  // For now, we'll navigate using the loan object from the list
                  // This route is kept for URL navigation support
                  return const LoansDashboardScreen();
                },
              ),
            ],
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  );
}

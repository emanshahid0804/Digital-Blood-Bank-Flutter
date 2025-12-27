import 'package:digital_blood_bank_2296/feature/authentication/presentation/screens/account_screen.dart';
import 'package:digital_blood_bank_2296/feature/authentication/presentation/screens/registration_screen.dart';
import 'package:digital_blood_bank_2296/feature/authentication/presentation/screens/sign_in_screen.dart';
import 'package:digital_blood_bank_2296/feature/user_management/presentation/screens/blood_group_selected_screen.dart';
import 'package:digital_blood_bank_2296/feature/user_management/presentation/screens/main_screen.dart';
import 'package:digital_blood_bank_2296/feature/user_management/presentation/screens/notifications_screen.dart';
import 'package:digital_blood_bank_2296/feature/user_management/presentation/screens/users_emailed_screen.dart';
import 'package:digital_blood_bank_2296/routes/go_router_refresh_stream.dart';
import 'package:digital_blood_bank_2296/splash/splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show Provider;




part 'routes.g.dart';
enum AppRoutes {
  splash, 
  main, 
  signIn,
  register,
  account,
  bloodGroupSelected,
  emailedUsers,
  notifications,
}

final firebaseAuthProvider = Provider<FirebaseAuth>(
  (ref) => FirebaseAuth.instance,
);

@riverpod
GoRouter goRouter(Ref ref) {
  final firebaseAuth = ref.watch(firebaseAuthProvider);
  return GoRouter(
      initialLocation: '/splash',
      debugLogDiagnostics: true,
      redirect: (ctx, state) {
        final isLoggedIn = firebaseAuth.currentUser!=null;
        if (isLoggedIn && (state.uri.toString() == '/signIn' || 
        state.uri.toString() == '/register')) {
          return'/main';
        } else if (!isLoggedIn && state.uri.toString().startsWith('/main')){
          return '/signIn';
        }
        return null;
      },
      refreshListenable: GoRouterRefreshStream(firebaseAuth.authStateChanges()),
      routes: [
        GoRoute(
          path: '/splash',
          name: AppRoutes.splash.name,
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/signIn',
          name: AppRoutes.signIn.name,
          builder: (context, state) => const SignInScreen(),
        ),
        GoRoute(
          path: '/register',
          name: AppRoutes.register.name,
          builder: (ctx, state) {
            final type = state.extra as String;
            return RegistrationScreen(type);
          },
        ),
        GoRoute(
          path: '/main',
          name: AppRoutes.main.name,
          builder: (context, state) => const MainScreen(),
          routes: [
           GoRoute(
          path: '/bloodGroupSelected',
          name: AppRoutes.bloodGroupSelected.name,
          builder: (ctx, state) {
            final bloodGroup = state.extra as String;
            return BloodGroupSelectedScreen(bloodGroup: bloodGroup);
          },
        ),
        GoRoute(
          path: '/account',
          name: AppRoutes.account.name,
          builder: (context, state) => const AccountScreen(),
        ),
         GoRoute(
          path: '/notifications',
          name: AppRoutes.notifications.name,
          builder: (context, state) => const NotificationsScreen(),
        ),
         GoRoute(
          path: '/emailedUsers',
          name: AppRoutes.emailedUsers.name,
          builder: (context, state) => const UsersEmailedScreen(userId: '',),
        ),
          ]
        ),
      ],
    ); //GoRouter
    }
    
    
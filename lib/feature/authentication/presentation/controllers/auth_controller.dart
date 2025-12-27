import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:digital_blood_bank_2296/feature/authentication/data/auth_repository.dart';
import 'package:digital_blood_bank_2296/feature/authentication/domain/app_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller.g.dart';

@riverpod
class AuthController extends _$AuthController {
  @override
  AsyncValue<AppUser?> build() {
    final firebaseUser = FirebaseAuth.instance.currentUser;

    if (firebaseUser == null) {
      return const AsyncData<AppUser?>(null);
    }

    // Start in loading state
    state = const AsyncLoading<AppUser?>();

    // Listen to user data from repository
    ref.read(authRepositoryProvider).loadUserInformation(firebaseUser.uid).listen(
      (user) {
        state = AsyncData<AppUser?>(user);
      },
      onError: (error, stackTrace) {
        state = AsyncError<AppUser?>(error, stackTrace);
      },
    );

    return state;
  }

  /// Sign in existing user
  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    if (email.trim().isEmpty || password.trim().isEmpty) {
      state = AsyncError('Ensure all fields are filled', StackTrace.current);
      return;
    }

    state = const AsyncLoading<AppUser>();

    state = await AsyncValue.guard(() async {
      final User? firebaseUser = await ref
          .read(authRepositoryProvider)
          .signInWithEmailAndPassword(email: email, password: password);

      if (firebaseUser == null) throw Exception('Failed to sign in');

      final stream =
          ref.read(authRepositoryProvider).loadUserInformation(firebaseUser.uid);

      final AppUser appUser = await stream.first;
      return appUser;
    });
  }

  /// Register new user & save to Realtime Database
  Future<void> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String phone,
    required String name,
    required String bloodGroup,
    required String type,
  }) async {
    if ([email, password, phone, name, bloodGroup, type].any((e) => e.trim().isEmpty)) {
      state = AsyncError('Ensure all fields are filled', StackTrace.current);
      return;
    }

    state = const AsyncLoading<AppUser>();

    state = await AsyncValue.guard(() async {
      final User? firebaseUser = await ref
          .read(authRepositoryProvider)
          .createUserWithEmailAndPassword(
            email: email,
            password: password,
            phone: phone,
            name: name,
            bloodGroup: bloodGroup,
            type: type,
          );

      if (firebaseUser == null) throw Exception('Failed to create user');

      final AppUser appUser = AppUser(
        userId: firebaseUser.uid,
        name: name,
        email: firebaseUser.email ?? '',
        phone: phone,
        bloodGroup: bloodGroup,
        type: type,
        createdAt: DateTime.now(),
      );

      return appUser;
    });
  }

  /// Sign out current user
  Future<void> signOut() async {
    state = const AsyncValue.loading(); // optional: show loading
    try {
      await FirebaseAuth.instance.signOut();
      state = const AsyncValue.data(null); // ✅ reset state safely
    } catch (e, st) {
      state = AsyncValue.error(e, st); // handle errors
    }
  }
}

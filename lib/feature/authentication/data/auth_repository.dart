import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:digital_blood_bank_2296/feature/authentication/domain/app_user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(FirebaseAuth.instance);
});

class AuthRepository {
  final FirebaseAuth _auth;
  final DatabaseReference _db = FirebaseDatabase.instance.ref();

  AuthRepository(this._auth);
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Current user
  User? get currentUser => _auth.currentUser;

  // Sign in
  Future<User?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email, 
      password: password
      );
    return cred.user;
  }

  // Register user & save to Realtime DB
  Future<User?> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String phone,
    required String name,
    required String bloodGroup,
    required String type,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email, 
      password: password
      );
    final user = cred.user;

    if (user != null) {
      await _db.child('users').child(user.uid).set({
        'name': name,
        'email': email,
        'phone': phone,
        'bloodGroup': bloodGroup,
        'type': type,
        'createdAt': DateTime.now().toIso8601String(),
      });
    }

    return user;
  }

  // Stream user info
  Stream<AppUser> loadUserInformation(String userId) {
    final ref = _db.child('users').child(userId);

    return ref.onValue.map((event) {
      final snapshot = event.snapshot;

      if (snapshot.value == null) {
        //Return an empty AppUser if no data exists.
        return AppUser(
          name: '',
          email: '',
          phone: '',
          bloodGroup: '',
          type: '',
          createdAt: DateTime.now(),
          userId: userId);
      }
      // Safely cast snapshot.value to Map
final data = Map<String, dynamic>.from(snapshot.value as Map);

// Create AppUser safely
return AppUser(
  userId: data['userId'] ?? '', // include userId
  name: data['name'] ?? '',
  email: data['email'] ?? '',
  phone: data['phone'] ?? '',
  bloodGroup: data['bloodGroup'] ?? '',
  type: data['type'] ?? '', 
  createdAt: data['createdAt'] != null
      ? DateTime.tryParse(data['createdAt'] as String) ?? DateTime.now()
      : DateTime.now(),
);

  });
  }
}

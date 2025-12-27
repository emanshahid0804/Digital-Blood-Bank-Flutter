// File: lib/feature/user_management/data/donor_provider.dart

import 'package:digital_blood_bank_2296/feature/authentication/domain/app_user.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


part 'donor_provider.g.dart'; // ✅ Must match the file name exactly

/// Stream provider for fetching all donors from Firebase Realtime Database
@riverpod
Stream<List<AppUser>> donorStream(Ref ref) {
  final refDb = FirebaseDatabase.instance.ref().child('users');

  return refDb.onValue.map((event) {
    final value = event.snapshot.value;

    if (value == null) return <AppUser>[];
    if (value is! Map) return <AppUser>[];

    final data = Map<String, dynamic>.from(value);

    return data.values.map((e) {
      if (e is Map) {
        return AppUser.fromMap(Map<String, dynamic>.from(e));
      } else {
        return null;
      }
    }).whereType<AppUser>().toList();
  });
}

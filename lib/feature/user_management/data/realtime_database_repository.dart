import 'package:firebase_database/firebase_database.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:digital_blood_bank_2296/feature/authentication/domain/app_user.dart';
import 'package:digital_blood_bank_2296/feature/user_management/domain/app_notification.dart';

part 'realtime_database_repository.g.dart';

class RealtimeDatabaseRepository {
  RealtimeDatabaseRepository(this._database);

  final FirebaseDatabase _database;

  // ================= DONORS =================
  Stream<List<AppUser>> loadDonors() {
    return _database.ref('users').orderByChild('type').equalTo('Donor').onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data == null) return [];
      return data.values.map((e) => AppUser.fromMap(Map<String, dynamic>.from(e))).toList();
    });
  }

  Stream<List<AppUser>> loadSpecificBloodGroupDonors(String bloodGroup) {
    return _database.ref('users').orderByChild('bloodGroup').equalTo(bloodGroup).onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data == null) return [];
      return data.values.map((e) => AppUser.fromMap(Map<String, dynamic>.from(e))).toList();
    });
  }

  // ================= EMAILED USERS =================
  Future<void> saveIdsToDatabase({
    required String recipientId,
    required String senderId,
  }) async {
    await _database.ref('emails/$recipientId/$senderId').set(true);
    await _database.ref('emails/$senderId/$recipientId').set(true);
  }

  Stream<List<String>> loadEmailedUserIds(String userId) {
    return _database.ref('emails/$userId').onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data == null) return [];
      return data.keys.cast<String>().toList();
    });
  }

  // ================= NOTIFICATIONS =================
  Future<void> addNotification({   // <--- renamed to singular
    required String recipientId,
    required String senderId,
    required AppNotification appNotification,
  }) async {
    final refRecipient = _database.ref('notifications/$recipientId').push();
    final refSender = _database.ref('notifications/$senderId').push();

    await refRecipient.set(appNotification.toMap());
    await refSender.set(appNotification.toMap());
  }

  Stream<List<AppNotification>> loadNotifications(String userId) {
    return _database.ref('notifications/$userId').onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data == null) return [];
      return data.values.map((e) => AppNotification.fromMap(Map<String, dynamic>.from(e))).toList();
    });
  }

  // ================= SINGLE USER =================
  Stream<AppUser> loadUserInformation(String userId) {
    return _database.ref('users/$userId').onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data == null) throw Exception('User not found');
      return AppUser.fromMap(Map<String, dynamic>.from(data));
    });
  }
}

/// ===================== RIVERPOD PROVIDERS =====================
@riverpod
RealtimeDatabaseRepository realtimeDatabaseRepository(Ref ref) {
  return RealtimeDatabaseRepository(FirebaseDatabase.instance);
}

@riverpod
Stream<List<AppUser>> loadDonors(Ref ref) {
  return ref.watch(realtimeDatabaseRepositoryProvider).loadDonors();
}

@riverpod
Stream<List<AppUser>> loadSpecificBloodGroupDonors(Ref ref, String bloodGroup) {
  return ref.watch(realtimeDatabaseRepositoryProvider).loadSpecificBloodGroupDonors(bloodGroup);
}

@riverpod
Stream<List<AppNotification>> loadNotifications(Ref ref, String userId) {
  return ref.watch(realtimeDatabaseRepositoryProvider).loadNotifications(userId);
}

@riverpod
Stream<List<String>> loadEmailedUserIds(Ref ref, String userId) {
  return ref.watch(realtimeDatabaseRepositoryProvider).loadEmailedUserIds(userId);
}

@riverpod
Stream<AppUser> loadUserInformation(Ref ref, String userId) {
  return ref.watch(realtimeDatabaseRepositoryProvider).loadUserInformation(userId);
}

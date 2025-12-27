import 'package:digital_blood_bank_2296/feature/user_management/data/realtime_database_repository.dart';
import 'package:digital_blood_bank_2296/feature/user_management/domain/app_notification.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'realtime_database_controller.g.dart';

@riverpod
class RealtimeDatabaseController extends _$RealtimeDatabaseController {
  
  @override
  FutureOr<void> build() {
    // initial state setup if needed
  }

  Future<void> saveIdsToDatabase({
    required String recipientId,
    required String donorId,
  }) async {
    final repository = ref.read(realtimeDatabaseRepositoryProvider);
    state = await AsyncValue.guard(() async {
      await repository.saveIdsToDatabase(
        recipientId: recipientId,
        senderId: donorId, // repository expects senderId
      );
    });
  }

  Future<void> addNotification({  // renamed to singular
    required String recipientId,
    required String donorId,
    required AppNotification appNotification,
  }) async {
    final repository = ref.read(realtimeDatabaseRepositoryProvider);
    state = await AsyncValue.guard(() async {
      await repository.addNotification(
        recipientId: recipientId,
        senderId: donorId, // match repository
        appNotification: appNotification,
      );
    });
  }
}

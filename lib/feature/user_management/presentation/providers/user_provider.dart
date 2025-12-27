import 'package:digital_blood_bank_2296/feature/authentication/domain/app_user.dart';
import 'package:digital_blood_bank_2296/feature/user_management/data/realtime_database_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_provider.g.dart';

@riverpod
Stream<AppUser> loadUserInformation(Ref ref, String userId) {
  final repo = ref.watch(realtimeDatabaseRepositoryProvider);
  return repo.loadUserInformation(userId);
}

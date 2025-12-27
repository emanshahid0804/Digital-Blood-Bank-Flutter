import 'dart:async';
import 'package:digital_blood_bank_2296/feature/user_management/data/mail_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mail_controller.g.dart';

@riverpod
class MailController extends _$MailController {
  @override
  FutureOr<void> build() {
    // Initialization logic if needed
  }

  Future<bool> sendEmail({
    required String donorEmail,
    required String recipientEmail,
    required String recipientName,
    required String recipientBloodGroup,
  }) async {
    try {
      // Set the state to loading
      state = const AsyncLoading();

      // Call repository to send email
      await ref.read(mailRepositoryProvider).sendEmail(
            donorEmail: donorEmail,
            recipientEmail: recipientEmail,
            recipientName: recipientName,
            recipientBloodGroup: recipientBloodGroup,
          );

      // If successful, set state to data
      state = const AsyncData(null);
      return true;
    } 
    catch (e, stackTrace) {
      // Must have at least one statement for Riverpod generator
      // Logging the error
      print('Error sending email: $e');
      state = AsyncError(e, stackTrace);
    }

    // Return false if sending failed
    return false;
  }
}

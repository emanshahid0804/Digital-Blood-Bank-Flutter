import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server/gmail.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mail_repository.g.dart';

class MailRepository {
  Future<void> sendEmail(
    {required String donorEmail,
    required String recipientEmail,
    required String recipientName,
    required String recipientBloodGroup}) async {

      const String username = 'emanshahid0704@gmail.com';
      const String password = '';

      final smtpServer = gmail(username, password);

      final message = Message()
      ..from = const Address(username, 'Digital Blood Bank')
      ..recipients.add(donorEmail)
      ..subject = 'Blood Donation request from $recipientName'
      ..text =
      "Hello, $recipientName is requesting a blood donation. Details:\n\n"
      "Name: $recipientName\n"
      "Email: $recipientEmail\n"
      "Blood Group: $recipientBloodGroup\n\n"
      "Kindly reach out. Thank you!"
    ..html = '<h1>Blood Donation Request</h1>'
      '<p><strong>Name:</strong> $recipientName</p>'
      '<p><strong>Email:</strong> $recipientEmail</p>'
      '<p><strong>Blood Group:</strong> $recipientBloodGroup</p>';

    try {
      await send(message, smtpServer);
    } on MailerException catch (e) {
      throw Exception('Failed to send email: ${e.message}');
    }
    }
}

@riverpod
MailRepository mailRepository (Ref ref){
  return MailRepository();
}
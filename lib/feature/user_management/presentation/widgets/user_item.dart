import 'package:digital_blood_bank_2296/feature/user_management/data/realtime_database_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digital_blood_bank_2296/common_widgets/async_value_widget.dart';
import 'package:digital_blood_bank_2296/feature/authentication/domain/app_user.dart';
import 'package:digital_blood_bank_2296/feature/authentication/presentation/controllers/auth_controller.dart';
import 'package:digital_blood_bank_2296/util/appstyles.dart';
import 'package:digital_blood_bank_2296/util/size_config.dart';
import 'package:url_launcher/url_launcher.dart';

class UserItem extends ConsumerWidget {
  final AppUser appUser;

  const UserItem(this.appUser, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    SizeConfig.init(context);

    final authAsync = ref.watch(authControllerProvider);

    return authAsync.when(
      data: (currentUser) {
        if (currentUser == null) return const SizedBox();

        final userId = currentUser.userId;
        final userDataAsync = ref.watch(loadUserInformationProvider(userId));

        return AsyncValueWidget<AppUser>(
          value: userDataAsync,
          data: (userData) {
            return Card(
              child: ListTile(
                leading: Image.asset(
                  'assets/blood.jpg',
                  height: SizeConfig.getProportionateHeight(100),
                  width: SizeConfig.getProportionateWidth(100),
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appUser.type.toUpperCase(),
                      style: Appstyles.normalTextStyle.copyWith(color: Colors.black),
                    ),
                    Text(
                      'Name: ${appUser.name}',
                      overflow: TextOverflow.ellipsis,
                      style: Appstyles.normalTextStyle.copyWith(color: Colors.black),
                    ),
                    Text(
                      'Email: ${appUser.email}',
                      overflow: TextOverflow.ellipsis,
                      style: Appstyles.normalTextStyle.copyWith(color: Colors.black),
                    ),
                    Text(
                      'Blood Group: ${appUser.bloodGroup}',
                      overflow: TextOverflow.ellipsis,
                      style: Appstyles.normalTextStyle.copyWith(color: Colors.black),
                    ),
                  ],
                ),
                trailing: ElevatedButton(
                  onPressed: () {
                    // Show contact popup
                    showContactDialog(
                      context,
                      appUser.email,
                      appUser.bloodGroup ?? 'N/A',
                      appUser.phone,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appstyles.mainColor,
                  ),
                  child: Text(
                    'CONTACT',
                    style: Appstyles.normalTextStyle,
                  ),
                ),
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Error: $e')),
    );
  }

  // ------------------------
  // Contact Popup Dialog
  // ------------------------
  void showContactDialog(
    BuildContext context,
    String email,
    String bloodGroup,
    String phone,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Column(
            children: const [
              Icon(Icons.favorite, color: Colors.red, size: 40),
              SizedBox(height: 8),
              Text('Contact Donor'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Blood Group: $bloodGroup'),
              const SizedBox(height: 6),
              Text('Email: $email'),
              const SizedBox(height: 6),
              Text('Phone: $phone'),
              const SizedBox(height: 12),
              const Text(
                'You can contact them via',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () => launchEmail(email),
                    child: const Icon(Icons.email, color: Colors.blue, size: 30),
                  ),
                  GestureDetector(
                    onTap: () => launchPhone(phone),
                    child: const Icon(Icons.phone, color: Colors.green, size: 30),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  // ------------------------
  // Helper Functions
  // ------------------------
  Future<void> launchEmail(String email) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    if (!await launchUrl(emailUri)) {
      throw 'Could not launch $emailUri';
    }
  }

  Future<void> launchPhone(String phone) async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phone,
    );
    if (!await launchUrl(phoneUri)) {
      throw 'Could not launch $phoneUri';
    }
  }
}

import 'package:digital_blood_bank_2296/common_widgets/async_value_widget.dart';
import 'package:digital_blood_bank_2296/feature/authentication/data/auth_repository.dart';
import 'package:digital_blood_bank_2296/feature/authentication/domain/app_user.dart';
import 'package:digital_blood_bank_2296/util/appstyles.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digital_blood_bank_2296/feature/user_management/data/realtime_database_repository.dart';
import 'package:digital_blood_bank_2296/common_widgets/async_value_ui.dart';
import 'package:flutter/material.dart';

/// StreamProvider to fetch a single AppUser by ID
final userStreamProvider = StreamProvider.family<AppUser, String>((ref, uId) {
  final repo = ref.read(authRepositoryProvider);
  return repo.loadUserInformation(uId);
});

class UsersEmailedScreen extends ConsumerWidget {
  final String userId; // Receive userId from parent

  const UsersEmailedScreen({required this.userId, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the list of emailed user IDs for this user
    final emailedAsyncValue = ref.watch(loadEmailedUserIdsProvider(userId));

    // Show error dialog if there’s an error loading the emailed IDs
    ref.listen<AsyncValue<List<String>>>(
      loadEmailedUserIdsProvider(userId),
      (_, state) => state.showAlertDialogOnError(context),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Emailed Users',
          style: Appstyles.titleTextStyle,
        ),
      ),
      body: AsyncValueWidget<List<String>>(
        value: emailedAsyncValue,
        data: (idList) {
          if (idList.isEmpty) {
            return const Center(child: Text('No one emailed yet'));
          }

          return ListView.builder(
            itemCount: idList.length,
            itemBuilder: (ctx, index) {
              final uId = idList[index];

              // Watch the stream for each user ID
              final userDataAsync = ref.watch(userStreamProvider(uId));

              return AsyncValueWidget<AppUser>(
                value: userDataAsync,
                data: (userData) {
                  return ListTile(
                    title: Text(userData.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(userData.email),
                        Text('Blood Group: ${userData.bloodGroup}'),
                      ],
                    ),
                    leading: userData.type == 'Donor'
                        ? Image.asset(
                            'assets/blood.jpg',
                            height: 50,
                            width: 50,
                          )
                        : null,
                    trailing: Text(
                      userData.type,
                      style: Appstyles.normalTextStyle
                          .copyWith(color: Colors.black),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:digital_blood_bank_2296/common_widgets/async_value_ui.dart';
import 'package:digital_blood_bank_2296/common_widgets/async_value_widget.dart';
import 'package:digital_blood_bank_2296/feature/authentication/domain/app_user.dart';
import 'package:digital_blood_bank_2296/feature/authentication/presentation/controllers/auth_controller.dart';
import 'package:digital_blood_bank_2296/feature/user_management/domain/app_notification.dart';
import 'package:digital_blood_bank_2296/feature/user_management/data/realtime_database_repository.dart';
import 'package:digital_blood_bank_2296/util/appstyles.dart';
import 'package:digital_blood_bank_2296/util/date_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the current logged-in user
    final authAsync = ref.watch(authControllerProvider);

    return authAsync.when(
      data: (user) {
        if (user == null) {
          return const Scaffold(
            body: Center(child: Text('User not logged in')),
          );
        }

        final userId = user.userId;

        // Watch notifications for this user
        final notificationsAsync = ref.watch(loadNotificationsProvider(userId));

        // Listen for errors and show alerts
        ref.listen<AsyncValue<List<AppNotification>>>(
          loadNotificationsProvider(userId),
          (_, state) => state.showAlertDialogOnError(context),
        );

        return Scaffold(
          appBar: AppBar(
            title: Text('Notifications', style: Appstyles.headingTextStyle),
            backgroundColor: Appstyles.mainColor,
          ),
          body: AsyncValueWidget<List<AppNotification>>(
            value: notificationsAsync,
            data: (notifications) {
              if (notifications.isEmpty) {
                return const Center(child: Text('No Notifications Yet'));
              }

              return ListView.builder(
                itemCount: notifications.length,
                itemBuilder: (ctx, index) {
                  final notification = notifications[index];

                  // Load sender information
                  final senderDataAsync =
                      ref.watch(loadUserInformationProvider(notification.senderId));

                  return AsyncValueWidget<AppUser>(
                    value: senderDataAsync,
                    data: (senderData) {
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: Image.asset(
                            'assets/blood.jpg',
                            height: 50,
                            width: 50,
                          ),
                          title: Text(
                            senderData.name,
                            style: Appstyles.normalTextStyle.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            notification.message,
                            style: Appstyles.normalTextStyle,
                          ),
                          trailing: Text(
                            formattedDateFromDateTime(notification.createdAt),
                            style: Appstyles.normalTextStyle.copyWith(fontSize: 12),
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Error: $e')),
    );
  }
}

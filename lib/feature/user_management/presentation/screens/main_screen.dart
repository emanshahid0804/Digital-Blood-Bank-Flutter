import 'package:digital_blood_bank_2296/common_widgets/async_value_ui.dart';
import 'package:digital_blood_bank_2296/common_widgets/async_value_widget.dart';
import 'package:digital_blood_bank_2296/feature/authentication/domain/app_user.dart';
import 'package:digital_blood_bank_2296/feature/authentication/presentation/controllers/auth_controller.dart';
import 'package:digital_blood_bank_2296/feature/user_management/data/donor_provider.dart';
import 'package:digital_blood_bank_2296/feature/user_management/presentation/widgets/main_drawer.dart';
import 'package:digital_blood_bank_2296/feature/user_management/presentation/widgets/user_item.dart';
import 'package:digital_blood_bank_2296/util/appstyles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUserAsync = ref.watch(authControllerProvider);
    final donorAsyncValue = ref.watch(donorStreamProvider);

    ref.listen<AsyncValue<List<AppUser>>>(
      donorStreamProvider,
      (previous, next) => next.showAlertDialogOnError(context),
    );

    return currentUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) {
          return const Scaffold(
            body: Center(child: Text('No user found')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text('Digital Blood Bank', style: Appstyles.headingTextStyle),
          ),
          drawer: const MainDrawer(), // No blood group filter needed
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: AsyncValueWidget<List<AppUser>>(
              value: donorAsyncValue,
              data: (donors) {
                // Show all donors (no blood group filter)
                final visibleDonors = currentUser.type == 'Receiver'
                    ? donors
                    : donors.where((d) => d.userId != currentUser.userId).toList();

                if (visibleDonors.isEmpty) {
                  return const Center(child: Text('No donors found.'));
                }

                // Sort by createdAt safely, nulls at the end
                visibleDonors.sort((a, b) {
                  if (a.createdAt == null && b.createdAt == null) return 0;
                  if (a.createdAt == null) return 1;
                  if (b.createdAt == null) return -1;
                  return a.createdAt!.compareTo(b.createdAt!);
                });

                return ListView.builder(
                  itemCount: visibleDonors.length,
                  itemBuilder: (ctx, index) {
                    final donor = visibleDonors[index];
                    return UserItem(donor);
                  },
                );
              },
            ),
          ),
        );
      },
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        body: Center(child: Text('Error: $e')),
      ),
    );
  }
}

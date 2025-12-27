import 'package:digital_blood_bank_2296/feature/authentication/presentation/controllers/auth_controller.dart';
import 'package:digital_blood_bank_2296/routes/routes.dart';
import 'package:digital_blood_bank_2296/util/appstyles.dart';
import 'package:digital_blood_bank_2296/util/size_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MainDrawer extends ConsumerWidget {
  final void Function(String?)? onSelectBloodGroup;

  const MainDrawer({super.key, this.onSelectBloodGroup});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(authControllerProvider);

    return Drawer(
      child: userAsync.when(
        loading: () =>
            const Center(child: CircularProgressIndicator()),

        error: (e, _) =>
            Center(child: Text('Error: $e')),

        data: (user) {
          if (user == null) {
            return const Center(child: Text('No user found'));
          }

          return SafeArea(
            child: Column(
              children: [
                DrawerHeader(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Appstyles.mainColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/blood.jpg',
                          height: SizeConfig.getProportionateHeight(40),
                          width: SizeConfig.getProportionateWidth(40),
                          fit: BoxFit.cover,
                        ),
                        Text(
                          'Digital Blood Bank',
                          style: Appstyles.titleTextStyle,
                        ),
                        Text(
                          user.name,
                          style: Appstyles.normalTextStyle,
                        ),
                        Text(
                          user.email,
                          style: Appstyles.normalTextStyle,
                        ),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Appstyles.mainColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(5, 0, 0, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _drawerItem(
                              context,
                              icon: Icons.home,
                              title: 'Home',
                              onTap: () =>
                                  context.goNamed(AppRoutes.main.name),
                            ),

                            _drawerItem(
                              context,
                              icon: Icons.handshake,
                              title: 'Same BG as me',
                              onTap: () => context.goNamed(
                                AppRoutes.bloodGroupSelected.name,
                                extra: user.bloodGroup,
                              ),
                            ),

                            const Divider(color: Colors.white),
                            Text(
                              'Blood Groups',
                              style: Appstyles.normalTextStyle,
                            ),

                            ...['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-']
                                .map(
                                  (bg) => _drawerItem(
                                    context,
                                    title: bg
                                        .replaceAll('+', ' Positive')
                                        .replaceAll('-', ' Negative'),
                                    onTap: () => context.goNamed(
                                      AppRoutes.bloodGroupSelected.name,
                                      extra: bg,
                                    ),
                                  ),
                                ),

                            const Divider(color: Colors.white),

                            _drawerItem(
                              context,
                              icon: Icons.notifications,
                              title: 'Notifications',
                              onTap: () => context.goNamed(
                                AppRoutes.notifications.name,
                              ),
                            ),

                            _drawerItem(
                              context,
                              icon: Icons.person,
                              title: 'My Account',
                              onTap: () => context.goNamed(
                                AppRoutes.account.name,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context, {
    IconData? icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: icon != null ? Icon(icon, size: 30) : null,
      title: Text(
        title,
        style: Appstyles.normalTextStyle.copyWith(fontSize: 17),
      ),
      onTap: onTap,
    );
  }
}

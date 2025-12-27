import 'package:digital_blood_bank_2296/common_widgets/async_value_widget.dart';
import 'package:digital_blood_bank_2296/feature/authentication/domain/app_user.dart';
import 'package:digital_blood_bank_2296/feature/user_management/data/realtime_database_repository.dart';
import 'package:digital_blood_bank_2296/feature/user_management/presentation/widgets/user_item.dart';
import 'package:digital_blood_bank_2296/util/appstyles.dart';
import 'package:digital_blood_bank_2296/util/size_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class BloodGroupSelectedScreen extends ConsumerWidget {
  const BloodGroupSelectedScreen({required this.bloodGroup, super.key});

  final String bloodGroup;

  @override
  Widget build(BuildContext context, WidgetRef ref){
    SizeConfig.init(context);

    final donorAsyncValue = ref.watch(loadSpecificBloodGroupDonorsProvider(bloodGroup));
  
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Blood Group $bloodGroup',
          style: Appstyles.titleTextStyle,
        ),
      ),
      body: Padding(
       padding: const EdgeInsets.all(8.0),
       child: Column(children: [
        Expanded(
          child: AsyncValueWidget<List<AppUser>>(
            value: donorAsyncValue, 
            data: (donors) {
              return donors.isEmpty 
              ? const Center (
                child: Text('No Donors yet!'),
                )
                : ListView.builder(
                  itemCount: donors.length,
                  itemBuilder: (ctx, index){
                    return UserItem(donors[index]);
                  },
                  );
            },
            ),
          ),
       ],),
     ),
      );
  }
}
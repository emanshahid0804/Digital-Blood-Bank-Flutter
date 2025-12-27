import 'package:digital_blood_bank_2296/util/size_config.dart';
import 'package:flutter/material.dart';
import 'package:digital_blood_bank_2296/util/appstyles.dart';

class CommonButton extends StatelessWidget {
  const CommonButton(
       {super.key,
       required this.onTap,
       required this.title,
       required this.isLoading});

    final VoidCallback onTap;
    final String title;
    final bool isLoading;

    @override
    Widget build(BuildContext context) {
      return InkWell(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          height: SizeConfig.getProportionateHeight(50),
          width: SizeConfig.screenWidth,
          decoration: BoxDecoration(
            color: Appstyles.mainColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: isLoading 
          ? const CircularProgressIndicator()
          : Text(title, style: Appstyles.normalTextStyle),
        ),
      );
    }
}
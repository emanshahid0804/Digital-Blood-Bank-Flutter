import 'package:digital_blood_bank_2296/common_widgets/async_value_ui.dart';
import 'package:digital_blood_bank_2296/common_widgets/common_button.dart';
import 'package:digital_blood_bank_2296/common_widgets/common_text_field.dart';
import 'package:digital_blood_bank_2296/feature/authentication/presentation/controllers/auth_controller.dart';
import 'package:digital_blood_bank_2296/routes/routes.dart';
import 'package:digital_blood_bank_2296/util/appstyles.dart';
import 'package:digital_blood_bank_2296/util/size_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegistrationScreen extends ConsumerStatefulWidget {
  const RegistrationScreen(this.type, {super.key});

  final String type;

  @override
  ConsumerState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends ConsumerState<RegistrationScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  String? _selectedBloodGroup;
  String _selectedCountryCode = '+92';

final List<String> _countryCodes = [
  '+92', // Pakistan
  '+91', // India
  '+1',  // USA
  '+44', // UK
  '+971', // UAE
  '+966', // Saudi Arabia
];


  final List<String> _bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'O+',
    'O-',
    'AB+',
    'AB-',
  ];

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    // Watch the state
    final state = ref.watch(authControllerProvider);

    // Show alert dialog on error
    ref.listen<AsyncValue<void>>(authControllerProvider, (_, state) {
      state.showAlertDialogOnError(context);
    });

    return SafeArea(
      child: Scaffold(
        backgroundColor: Appstyles.mainColor,
        body: Padding(
          padding: EdgeInsets.fromLTRB(
            SizeConfig.getProportionateWidth(10),
            SizeConfig.getProportionateHeight(50),
            SizeConfig.getProportionateWidth(10),
            0,
          ),
          child: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Image.asset(
                    'assets/blood.jpg',
                    height: SizeConfig.getProportionateHeight(100),
                    width: SizeConfig.getProportionateWidth(100),
                    fit: BoxFit.cover,
                  ),
                  Text(
                    '${widget.type} Registration',
                    style: Appstyles.titleTextStyle
                        .copyWith(color: Colors.black),
                  ),
                  SizedBox(height: SizeConfig.getProportionateHeight(25)),
                  CommonTextField(
                    hintText: 'Enter Name...',
                    textInputType: TextInputType.text,
                    controller: _nameController,
                  ),
                  SizedBox(height: SizeConfig.getProportionateHeight(10)),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedBloodGroup,
                    decoration: InputDecoration(
                      labelText: 'Select Blood Group',
                      labelStyle: Appstyles.normalTextStyle
                          .copyWith(color: Colors.black),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors.black,
                          style: BorderStyle.solid,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    items: _bloodGroups.map((String group) {
                      return DropdownMenuItem<String>(
                        value: group,
                        child: Text(
                          group,
                          style: Appstyles.normalTextStyle
                              .copyWith(color: Colors.black),
                        ),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedBloodGroup = newValue;
                      });
                    },
                  ),
                  SizedBox(height: SizeConfig.getProportionateHeight(10)),
                  Row(
                  children: [
                   DropdownButton<String>(
                   value: _selectedCountryCode,
                   items: _countryCodes.map((code) {
                   return DropdownMenuItem(
                   value: code,
                     child: Text(code),
                       );
                   }).toList(),
                     onChanged: (value) {
                   setState(() {
                  _selectedCountryCode = value!;
                      });
                    },
                  ),
               const SizedBox(width: 10),
               Expanded(
                 child: TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                  labelText: 'Phone Number',
                   prefixIcon: Icon(Icons.phone),
                       ),
                      ),
                     ),
                    ],
                   ),

                  SizedBox(height: SizeConfig.getProportionateHeight(10)),
                  CommonTextField(
                    hintText: 'Enter Email...',
                    textInputType: TextInputType.emailAddress,
                    controller: _emailController,
                  ),
                  SizedBox(height: SizeConfig.getProportionateHeight(10)),
                  CommonTextField(
                    hintText: 'Enter password...',
                    textInputType: TextInputType.text,
                    controller: _passwordController,
                  ),
                  SizedBox(height: SizeConfig.getProportionateHeight(10)),
                  CommonButton(
                    onTap: () {
                      final email = _emailController.text.trim();
                      final password = _passwordController.text.trim();
                      final name = _nameController.text.trim();
                      final phone =
                      '$_selectedCountryCode${_phoneController.text.trim()}';


                      if (_selectedBloodGroup == null) {
                        // Show a quick snack if blood group is not selected
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Please select a blood group')),
                        );
                        return;
                      }

                      ref
                          .read(authControllerProvider.notifier)
                          .createUserWithEmailAndPassword(
                            email: email,
                            password: password,
                            name: name,
                            phone: phone,
                            bloodGroup: _selectedBloodGroup!,
                            type: widget.type,
                          );
                    },
                    title: 'Register Me Now',
                    isLoading: state.isLoading,
                  ),
                  SizedBox(height: SizeConfig.getProportionateHeight(15)),
                  Text(
                    'OR',
                    style: Appstyles.titleTextStyle.copyWith(color: Colors.black),
                  ),
                  SizedBox(height: SizeConfig.getProportionateHeight(15)),
                  GestureDetector(
                    onTap: () {
                      context.goNamed(AppRoutes.signIn.name);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      width: SizeConfig.screenWidth,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.black,
                          width: 2,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Text(
                        'Go to Sign In',
                        style:
                            Appstyles.normalTextStyle.copyWith(color: Colors.black),
                      ),
                    ),
                  ),
                  SizedBox(height: SizeConfig.getProportionateHeight(10)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

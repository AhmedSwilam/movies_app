import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icons_plus/icons_plus.dart';

import '../../../../../constants/constants.dart';
import '../../../../../constants/size_config.dart';
import '../../../../../core/logic_helper/navigation_manager/navigation_manager.dart';
import '../../../../../core/ui_helper/custom_button.dart';
import '../../../../../core/ui_helper/custom_edit_text.dart';
import '../../domain/sign_in_cubit/sign_in_cubit.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final bool isKeyboardVisible = MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: BlocConsumer<SignInCubit, SignInState>(
        listener: (context, state) async {
          if (state is LoggedIn) {
            await context.read<SignInCubit>().cacheUserData();
            // NavigationManager.pushReplacement(BottomNavBar());
          } else if (state is SignInError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: AppColors.primaryLight,
              ),
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: SizeConfig.screenHeight * 0.10),
                        Image.asset(AppImages.logo),
                        const SizedBox(height: 40),
                        Text(
                          "welcome".tr(),
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(
                          "welcome_msg".tr(),
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(height: 30),
                        CustomTextField(
                          controller: _usernameController,
                          hintText: "username".tr(),
                        ),
                        const SizedBox(height: 10),
                        CustomTextField(
                          hintText: "password".tr(),
                          obscureText: true,
                          controller: _passwordController,
                        ),
                        const SizedBox(height: 20),
                        buildSignINButtonView(),
                        const SizedBox(height: 40),
                        Text(
                          "forgotPassword".tr(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 50),
                      ],
                    ),
                  ),
                ),
              ),
              if (!isKeyboardVisible)
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Image.asset(AppImages.loginSide),
                ),
              if (state is SignInLoading)
                Container(
                  color: Colors.black.withOpacity(0.3),
                  child: const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget buildSignINButtonView() {
    return SizedBox(
      width: SizeConfig.infinityWidth,
      child: CustomTransparentButton(
        text: "login".tr(),
        showBorder: false,
        backgroundColor: AppColors.primary,
        onPressed: () async {
          if (_usernameController.text.isNotEmpty &&
              _passwordController.text.isNotEmpty) {
            context.read<SignInCubit>().login(
              userName: _usernameController.text.trim(),
              password: _passwordController.text.trim(),
            );
          } else {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("pleaseEnterUserName".tr())));
          }
        },
      ),
    );
  }
}

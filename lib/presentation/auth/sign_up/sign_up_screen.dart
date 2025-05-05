import 'dart:io';

import 'package:boilerplate/data/constant/app_assets.dart';
import 'package:boilerplate/data/constant/app_color.dart';
import 'package:boilerplate/data/constant/app_font.dart';
import 'package:boilerplate/injection.dart';
import 'package:boilerplate/presentation/auth/sign_up/bloc/sign_up_bloc.dart';
import 'package:boilerplate/presentation/auth/sign_up/widget/item_social_media.dart';
import 'package:boilerplate/presentation/widgets/button/base_button.dart';
import 'package:boilerplate/presentation/widgets/check_box/check_box_with_text.dart';
import 'package:boilerplate/presentation/widgets/field/base_text_input.dart';
import 'package:boilerplate/presentation/widgets/field/password_text_input.dart';
import 'package:boilerplate/presentation/landing/landing_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpScreen extends StatefulWidget {
  static const routeName = '/sign-up';
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  FocusNode focusNode = FocusNode();
  late SignUpBloc signUpBloc;
  @override
  void initState() {
    super.initState();
    signUpBloc = getIt<SignUpBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          sectionHeader(),
          const SizedBox(height: 32),
          sectionFormSignup(),
          const SizedBox(height: 32),
          sectionDivider(),
          const SizedBox(height: 32),
          sectionSocialMedia(),
          const Spacer(),
          sectionSignInButton(),
        ],
      ),
    );
  }

  Row sectionSocialMedia() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ItemButtonSocialMedia(
          icon: AppAssets.facebookIcon,
          onTap: () {},
        ),
        const SizedBox(width: 32),
        ItemButtonSocialMedia(
          icon: AppAssets.googleIcon,
          onTap: () {},
        ),
        Platform.isIOS ? const SizedBox(width: 32) : const SizedBox(),
        Platform.isIOS
            ? ItemButtonSocialMedia(
                icon: AppAssets.appleIcon,
                onTap: () {},
              )
            : const SizedBox()
      ],
    );
  }

  Column sectionHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 82),
        Padding(
          padding: const EdgeInsets.only(left: 0),
          child: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios,
              color: AppColor.primaryColor,
              size: 24,
            ),
          ),
        ),
        const SizedBox(height: 32),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text("Create your Account", style: AppFont.text42Bold),
        ),
      ],
    );
  }

  Widget sectionFormSignup() {
    return BlocBuilder<SignUpBloc, SignUpState>(
      bloc: signUpBloc,
      builder: (context, state) {
        return Column(children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: BaseTextInput(
              textFieldController: emailController,
              label: "Email",
              prefixIcon: Icons.email,
              showIconPrefix: true,
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: PasswordTextInput(
                controller: passwordController, onChange: (val) {}),
          ),
          const SizedBox(height: 16),
          CheckBoxText(
            title: "Remember me",
            val: state.isChecked,
            onChange: (val) {
              signUpBloc.add(SignUpCheckBoxChangedEvent(isChecked: val));
            },
          ),
          const SizedBox(height: 32),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: BaseButton(
              title: "Sign Up",
              onTap: () {},
            ),
          ),
        ]);
      },
    );
  }

  Padding sectionDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: Divider(
              thickness: 1,
              color: AppColor.primaryColor.withValues(alpha: .2),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            "or continue with",
            style: AppFont.text14SemiBold.copyWith(
              color: AppColor.primaryColor.withValues(alpha: .7),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Divider(
              thickness: 1,
              color: AppColor.primaryColor.withValues(alpha: .2),
            ),
          ),
        ],
      ),
    );
  }

  Container sectionSignInButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Already have an account? ",
            style: AppFont.text14Normal.copyWith(
              color: AppColor.primaryColor.withValues(alpha: .5),
            ),
          ),
          const SizedBox(width: 4),
          InkWell(
            onTap: () => Navigator.pushNamed(context, LandingScreen.routeName),
            child: Text(
              "Sign in",
              style: AppFont.text14Bold.copyWith(
                color: AppColor.primaryColor,
              ),
            ),
          )
        ],
      ),
    );
  }
}

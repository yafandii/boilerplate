import 'dart:io';

import 'package:boilerplate/data/constant/app_assets.dart';
import 'package:boilerplate/data/constant/app_color.dart';
import 'package:boilerplate/data/constant/app_font.dart';
import 'package:boilerplate/presentation/auth/login/widget/social_media_button.dart';
import 'package:boilerplate/presentation/global_widget/button/base_button.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Image.asset(
              AppAssets.loginImage,
              height: 200,
            ),
            const SizedBox(height: 24),
            Text(
              "Let's you in",
              style: AppFont.text30Bold,
            ),
            const SizedBox(height: 32),
            SocialMediaButton(
              color: AppColor.backgroundColor,
              title: "Continue with Facebook",
              icon: AppAssets.facebookIcon,
              onTap: () {},
            ),
            const SizedBox(height: 16),
            SocialMediaButton(
              color: AppColor.backgroundColor,
              title: "Continue with Google",
              icon: AppAssets.googleIcon,
              onTap: () {},
            ),
            const SizedBox(height: 16),
            Platform.isAndroid
                ? Container()
                : SocialMediaButton(
                    color: AppColor.backgroundColor,
                    title: "Continue with Apple",
                    icon: AppAssets.appleIcon,
                    onTap: () {},
                  ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: Divider(
                      thickness: 1,
                      color: AppColor.primaryColor.withValues(alpha: .1),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "or",
                    style: AppFont.text18SemiBold.copyWith(
                      color: AppColor.primaryColor.withValues(alpha: .7),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Divider(
                      thickness: 1,
                      color: AppColor.primaryColor.withValues(alpha: .1),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              width: double.infinity,
              child: BaseButton(
                title: "Sign in with password",
                onTap: () {},
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: AppFont.text14Normal.copyWith(
                      color: AppColor.primaryColor.withValues(alpha: .5),
                    ),
                  ),
                  const SizedBox(width: 4),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "Sign up",
                      style: AppFont.text14Bold.copyWith(
                        color: AppColor.primaryColor,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

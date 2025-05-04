import 'package:boilerplate/data/constant/app_assets.dart';
import 'package:boilerplate/data/constant/app_color.dart';
import 'package:boilerplate/data/constant/app_font.dart';
import 'package:boilerplate/presentation/global_widget/button/base_button.dart';
import 'package:flutter/material.dart';

class Onboarding extends StatefulWidget {
  static const routeName = '/onboarding';
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppAssets.onboardingImage,
                    height: MediaQuery.of(context).size.height * 0.4,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "We provide high quality products just for you",
                    style: AppFont.text30Bold,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: BaseButton(
                title: "Get Started",
                color: AppColor.primaryColor,
                onTap: () {},
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

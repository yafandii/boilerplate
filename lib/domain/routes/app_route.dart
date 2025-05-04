import 'package:boilerplate/injection.dart';
import 'package:boilerplate/presentation/auth/landing/landing_screen.dart';
import 'package:boilerplate/presentation/home.dart/bloc/home_bloc.dart';
import 'package:boilerplate/presentation/home.dart/home_screen.dart';
import 'package:boilerplate/presentation/onboarding/onboarding_screen.dart';
import 'package:boilerplate/presentation/splash_screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoute {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case SplashScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );
      case HomeScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<HomeBloc>(
            create: (_) => getIt<HomeBloc>(),
            child: const HomeScreen(),
          ),
        );
      case Onboarding.routeName:
        return MaterialPageRoute(
          builder: (_) => const Onboarding(),
        );
      case LandingScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => const LandingScreen(),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Container(),
        );
    }
  }
}

import 'package:boilerplate/data/constant/app_env.dart';
import 'package:boilerplate/data/constant/app_string.dart';
import 'package:boilerplate/injection.dart';
import 'package:boilerplate/presentation/home.dart/bloc/home_bloc.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeBloc _homeBloc;

  @override
  void initState() {
    super.initState();
    _homeBloc = getIt<HomeBloc>();
    _homeBloc.add(GetProductsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: AppEnvironment.env == AppString.appDev,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Boilerplate'),
        ),
        body: const Center(child: Text('Hello World!!')),
      ),
    );
  }
}

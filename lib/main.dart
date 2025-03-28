import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'emplo_prof_mang/bloc/emplo_prof_bloc.dart';
import 'emplo_view_wasdetails/bloc/emplo_view_wasdetails_bloc.dart';
import 'screens/user_models/emplo_profile_man/bloc/profileman_bloc.dart';
import 'screens/user_models/splash_screen.dart';
import 'user_authentication/login/bloc/login_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LoginBloc(),
        ),
        BlocProvider(
          create: (context) => ProfilemanBloc(),
        ),
        BlocProvider(
          create: (context) => EmploProfBloc(),
        ),
         BlocProvider(
          create: (context) => EmploViewWasdetailsBloc(),
        ),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}

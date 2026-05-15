import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/addcards/pages/post_add_screen.dart';
import 'package:flutter_application_1/features/favourites/bloc/favourite_bloc.dart';
import 'package:flutter_application_1/features/home/ads/presentation/pages/ad_details_screen.dart';
import 'package:flutter_application_1/features/home/ads/presentation/pages/ad_success.screen.dart';

import 'package:flutter_application_1/features/home/presentation/pages/homescreen.dart';


import 'package:flutter_application_1/features/home/home/bloc/guest_bloc.dart';
import 'package:flutter_application_1/presentation/screens/main_page.dart';
import 'package:flutter_application_1/presentation/screens/otpScreen.dart';
import 'package:flutter_application_1/presentation/screens/register_screen.dart';
import 'package:flutter_application_1/presentation/screens/report_screen.dart';
import 'package:flutter_application_1/presentation/screens/splash_screen.dart';
import 'package:flutter_application_1/presentation/screens/login_screen.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
       providers: [
    BlocProvider(create: (_) => HomeBloc()..add(const HomeInitialized())),
    BlocProvider(create: (_) => FavouriteBloc()..add(const FavouriteLoaded())),
     
      ],child: MaterialApp(debugShowCheckedModeBanner: false,
        home: const HomePage(),
        routes: 
        {
          '/login': (context) => const LoginScreen(),
          '/otp': (context) => const OtpScreen(),
          '/register': (context) => const RegisterScreen(),
          '/home': (context) => const HomeScreen(),
       
          '/report': (context) => const ReportScreen(),
          '/main':(context) => const HomePage(),
          '/adSucesss':(context) => const  AdSuccessScreen(adRef: '',),
          '/postAdd':(context) => const  PostAdScreen()

        },)
    );
  }
}
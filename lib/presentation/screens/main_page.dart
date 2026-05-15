import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/addcards/pages/post_add_screen.dart';
import 'package:flutter_application_1/features/favourites/bloc/favourite_bloc.dart';
import 'package:flutter_application_1/features/favourites/favourites_screen.dart';
import 'package:flutter_application_1/features/home/home/bloc/guest_bloc.dart';
import 'package:flutter_application_1/features/home/presentation/pages/homescreen.dart';
import 'package:flutter_application_1/features/adPlay/screens/play_screen.dart';
import 'package:flutter_application_1/presentation/core/widgets/bottomnav.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomePage> {
  int _currentIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();

    _screens = [
      const HomeScreen(),
      const FavouritesScreen(),
      const SubmissionHistoryScreen (),
      const PostAdScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeBloc()..add(const HomeInitialized())),
          BlocProvider(
              create: (_) => FavouriteBloc()..add(const FavouriteLoaded())),
        
      
      ],
           child: Scaffold(
        body: _screens[_currentIndex],
        bottomNavigationBar: CustomBottomNav(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      ),
 
    );
  }
}

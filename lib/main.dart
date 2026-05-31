import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

import 'Screen/login_screen.dart';
import 'Screen/register_screen.dart';
import 'Screen/home_user_screen.dart';
import 'Screen/home_owner_screen.dart';
import 'Screen/favorite_screen.dart';
import 'Screen/profile_screen.dart';
import 'Screen/add_place_screen.dart';
import 'Screen/admin_screen.dart';

void main() async {

  WidgetsFlutterBinding
      .ensureInitialized();

  await Firebase.initializeApp(
    options:
    DefaultFirebaseOptions
        .currentPlatform,
  );

  runApp(
      const MyApp());
}

class MyApp
    extends StatelessWidget {

  const MyApp(
      {super.key});

  @override
  Widget build(
      BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner:
      false,

      title:
      'Study Room Finder',

      theme:
      ThemeData(
        colorScheme:
        ColorScheme
            .fromSeed(
          seedColor:
          const Color(
              0xFF439435),
        ),
        useMaterial3:
        true,
      ),

      initialRoute:
      '/login',

      routes: {

        '/login':
            (context) =>
        const LoginScreen(),

        '/register':
            (context) =>
        const RegisterScreen(),

        '/home_user':
            (context) =>
        const HomeUserScreen(),

        '/home_owner':
            (context) =>
        const HomeOwnerScreen(),

        '/favorite':
            (context) =>
        const FavoriteScreen(),

        '/profile':
            (context) =>
        const ProfileScreen(),

        '/add_place':
            (context) =>
        const AddPlaceScreen(),

        '/admin':
            (context) =>
        const AdminScreen(),
      },
    );
  }
}
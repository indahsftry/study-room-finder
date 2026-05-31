import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  bool isLoading = false;

  Future<void> login() async {

    final email =
    emailController.text.trim();

    final password =
    passwordController.text.trim();

    // ADMIN LOGIN
    if (email ==
        'admin@gmail.com' &&
        password ==
            'admin123') {

      Navigator.pushReplacementNamed(
        context,
        '/admin',
      );

      return;
    }

    try {

      setState(() {
        isLoading = true;
      });

      final credential =
      await FirebaseAuth
          .instance
          .signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid =
          credential.user!.uid;

      final userDoc =
      await FirebaseFirestore
          .instance
          .collection('users')
          .doc(uid)
          .get();

      final role =
      userDoc['role'];

      if (role == 'owner') {

        Navigator.pushReplacementNamed(
          context,
          '/home_owner',
        );

      } else {

        Navigator.pushReplacementNamed(
          context,
          '/home_user',
        );
      }

    } on FirebaseAuthException
    catch (e) {

      ScaffoldMessenger.of(
          context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.message ??
                'Login gagal',
          ),
        ),
      );

    } finally {

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      backgroundColor:
      Colors.white,

      body:
      SingleChildScrollView(
        padding:
        const EdgeInsets.all(25),
        child: Column(
          children: [

            const SizedBox(
                height: 80),

            const Text(
              'Study Room Finder',
              style: TextStyle(
                fontSize: 28,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
                height: 50),

            TextField(
              controller:
              emailController,
              decoration:
              InputDecoration(
                hintText:
                'Email',
                filled: true,
                fillColor:
                Colors.grey[100],
                border:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(
                      12),
                  borderSide:
                  BorderSide.none,
                ),
              ),
            ),

            const SizedBox(
                height: 20),

            TextField(
              controller:
              passwordController,
              obscureText: true,
              decoration:
              InputDecoration(
                hintText:
                'Password',
                filled: true,
                fillColor:
                Colors.grey[100],
                border:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(
                      12),
                  borderSide:
                  BorderSide.none,
                ),
              ),
            ),

            const SizedBox(
                height: 30),

            ElevatedButton(
              onPressed:
              isLoading
                  ? null
                  : login,
              style:
              ElevatedButton
                  .styleFrom(
                backgroundColor:
                const Color(
                    0xFF439435),
                minimumSize:
                const Size(
                    double.infinity,
                    50),
              ),
              child:
              isLoading
                  ? const CircularProgressIndicator(
                color:
                Colors.white,
              )
                  : const Text(
                'Login',
                style:
                TextStyle(
                  color:
                  Colors.white,
                ),
              ),
            ),

            const SizedBox(
                height: 20),

            TextButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/register',
                );
              },
              child: const Text(
                'Belum punya akun? Register',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
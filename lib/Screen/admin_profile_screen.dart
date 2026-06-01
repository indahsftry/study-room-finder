import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:studyroom_finder/Screen/admin_screen.dart';
import 'package:studyroom_finder/Screen/manage_user_screen.dart';

class AdminProfileScreen extends StatefulWidget {
  const AdminProfileScreen({super.key});

  @override
  State<AdminProfileScreen> createState() =>
      _AdminProfileScreenState();
}

class _AdminProfileScreenState
    extends State<AdminProfileScreen> {

  int currentIndex = 2;

  Future<void> logout() async {

    await FirebaseAuth.instance
        .signOut();

    if (mounted) {

      Navigator.pushNamedAndRemoveUntil(
        context,
        '/login',
            (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FA),

      bottomNavigationBar:
      BottomNavigationBar(
        currentIndex:
        currentIndex,

        selectedItemColor:
        const Color(
            0xFF439435),

        onTap:
            (index) {

          if (index == 0) {

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder:
                    (context) =>
                const AdminScreen(),
              ),
            );

          } else if (index ==
              1) {

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder:
                    (context) =>
                const ManageUserScreen(),
              ),
            );
          }
        },

        items: const [

          BottomNavigationBarItem(
            icon:
            Icon(Icons.dashboard),
            label:
            'Dashboard',
          ),

          BottomNavigationBarItem(
            icon:
            Icon(Icons.people),
            label:
            'Users',
          ),

          BottomNavigationBarItem(
            icon:
            Icon(Icons.person),
            label:
            'Profile',
          ),
        ],
      ),

      body: Column(
        children: [

          Container(
            padding:
            const EdgeInsets.only(
              top: 60,
              bottom: 40,
            ),

            width:
            double.infinity,

            decoration:
            const BoxDecoration(
              color:
              Color(0xFF439435),
              borderRadius:
              BorderRadius.only(
                bottomLeft:
                Radius.circular(30),
                bottomRight:
                Radius.circular(30),
              ),
            ),

            child: const Column(
              children: [

                CircleAvatar(
                  radius:
                  50,
                  backgroundColor:
                  Colors.white,
                  child: Icon(
                    Icons.admin_panel_settings,
                    size:
                    55,
                    color:
                    Color(
                        0xFF439435),
                  ),
                ),

                SizedBox(
                    height:
                    15),

                Text(
                  'Admin Profile',
                  style:
                  TextStyle(
                    color:
                    Colors.white,
                    fontSize:
                    24,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                SizedBox(
                    height:
                    5),

                Text(
                  'Kelola sistem aplikasi',
                  style:
                  TextStyle(
                    color:
                    Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(
              height:
              30),

          Expanded(
            child:
            Padding(
              padding:
              const EdgeInsets.symmetric(
                  horizontal:
                  25),

              child:
              ListView(
                children: [

                  ListTile(
                    leading:
                    const Icon(
                      Icons.logout,
                      color:
                      Colors.red,
                    ),

                    title:
                    const Text(
                      'Logout',
                      style:
                      TextStyle(
                        color:
                        Colors.red,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    onTap:
                    logout,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
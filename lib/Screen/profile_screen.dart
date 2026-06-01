import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:studyroom_finder/Screen/home_user_screen.dart';
import 'package:studyroom_finder/Screen/favorite_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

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
  Widget build(
      BuildContext context) {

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
                const HomeUserScreen(),
              ),
            );

          } else if (index ==
              1) {

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder:
                    (context) =>
                const FavoriteScreen(),
              ),
            );
          }
        },

        items: const [

          BottomNavigationBarItem(
            icon:
            Icon(Icons.home),
            label:
            'Home',
          ),

          BottomNavigationBarItem(
            icon:
            Icon(Icons.favorite),
            label:
            'Favorite',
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
              left: 20,
              right: 20,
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
                    Icons.person,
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
                  'User Profile',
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
                  'Kelola akun kamu',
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

                  _buildMenuTile(
                    Icons.person_outline,
                    "Edit Profile",
                  ),

                  _buildMenuTile(
                    Icons.settings_outlined,
                    "Settings",
                  ),

                  _buildMenuTile(
                    Icons.help_outline,
                    "Help Center",
                  ),

                  const Divider(
                      height:
                      40),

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

  Widget _buildMenuTile(
      IconData icon,
      String title) {

    return ListTile(
      leading:
      Icon(
        icon,
        color:
        Colors.grey[700],
      ),

      title:
      Text(
        title,
        style:
        const TextStyle(
          fontWeight:
          FontWeight.w500,
        ),
      ),

      trailing:
      const Icon(
        Icons.arrow_forward_ios,
        size:
        16,
        color:
        Colors.grey,
      ),

      onTap: () {},
    );
  }
}
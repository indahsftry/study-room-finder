import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:studyroom_finder/Screen/home_user_screen.dart';
import 'package:studyroom_finder/Screen/profile_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() =>
      _FavoriteScreenState();
}

class _FavoriteScreenState
    extends State<FavoriteScreen> {

  int currentIndex = 1;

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
                const HomeUserScreen(),
              ),
            );

          } else if (index ==
              2) {

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder:
                    (context) =>
                const ProfileScreen(),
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
              right: 25,
              bottom: 40,
            ),
            width: double.infinity,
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
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [

                Text(
                  'Tempat Favorit',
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
                    height: 8),

                Text(
                  'Daftar tempat belajar yang kamu sukai',
                  style:
                  TextStyle(
                    color:
                    Colors.white70,
                    fontSize:
                    15,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child:
            StreamBuilder<
                QuerySnapshot>(
              stream:
              FirebaseFirestore
                  .instance
                  .collection(
                  'places')
                  .where(
                  'favorite',
                  isEqualTo:
                  true)
                  .snapshots(),

              builder:
                  (context,
                  snapshot) {

                if (snapshot
                    .connectionState ==
                    ConnectionState
                        .waiting) {

                  return const Center(
                    child:
                    CircularProgressIndicator(),
                  );
                }

                if (!snapshot
                    .hasData ||
                    snapshot.data!
                        .docs
                        .isEmpty) {

                  return const Center(
                    child: Text(
                      "Belum ada favorite",
                    ),
                  );
                }

                final favorites =
                    snapshot
                        .data!
                        .docs;

                return ListView.builder(
                  padding:
                  const EdgeInsets.all(
                      20),
                  itemCount:
                  favorites.length,

                  itemBuilder:
                      (context,
                      index) {

                    final place =
                    favorites[
                    index];

                    final img =
                    place['image'];

                    return Container(
                      margin:
                      const EdgeInsets.only(
                          bottom:
                          15),
                      padding:
                      const EdgeInsets.all(
                          12),

                      decoration:
                      BoxDecoration(
                        color:
                        Colors.white,
                        borderRadius:
                        BorderRadius.circular(
                            20),
                      ),

                      child: Row(
                        children: [

                          ClipRRect(
                            borderRadius:
                            BorderRadius.circular(
                                15),

                            child:
                            img.startsWith(
                                'assets/')
                                ? Image.asset(
                              img,
                              width:
                              90,
                              height:
                              90,
                              fit:
                              BoxFit.cover,
                            )
                                : Image.memory(
                              base64Decode(
                                  img),
                              width:
                              90,
                              height:
                              90,
                              fit:
                              BoxFit.cover,
                            ),
                          ),

                          const SizedBox(
                              width:
                              15),

                          Expanded(
                            child:
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [

                                Text(
                                  place['title'],
                                  style:
                                  const TextStyle(
                                    fontWeight:
                                    FontWeight.bold,
                                    fontSize:
                                    16,
                                  ),
                                ),

                                const SizedBox(
                                    height:
                                    5),

                                Text(
                                  place['location'],
                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          IconButton(
                            onPressed:
                                () async {

                              await FirebaseFirestore
                                  .instance
                                  .collection(
                                  'places')
                                  .doc(
                                  place.id)
                                  .update({
                                'favorite':
                                false,
                              });
                            },

                            icon:
                            const Icon(
                              Icons.favorite,
                              color:
                              Colors.red,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
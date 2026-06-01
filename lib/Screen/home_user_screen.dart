import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:studyroom_finder/Screen/detail_screen.dart';
import 'package:studyroom_finder/Screen/favorite_screen.dart';
import 'package:studyroom_finder/Screen/profile_screen.dart';

class HomeUserScreen extends StatefulWidget {
  const HomeUserScreen({super.key});

  @override
  State<HomeUserScreen> createState() =>
      _HomeUserScreenState();
}

class _HomeUserScreenState
    extends State<HomeUserScreen> {

  String searchText = '';
  int currentIndex = 0;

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

          if (index == 1) {

            Navigator.push(
              context,
              MaterialPageRoute(
                builder:
                    (context) =>
                const FavoriteScreen(),
              ),
            );

          } else if (index ==
              2) {

            Navigator.push(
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

          // HEADER
          Container(
            padding:
            const EdgeInsets.only(
              top: 60,
              left: 20,
              right: 20,
              bottom: 25,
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
                Radius.circular(
                    30),
                bottomRight:
                Radius.circular(
                    30),
              ),
            ),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                const Row(
                  children: [

                    Icon(
                      Icons.location_on,
                      color:
                      Colors.white,
                    ),

                    SizedBox(
                        width:
                        5),

                    Text(
                      'Padang',
                      style:
                      TextStyle(
                        color:
                        Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                    height:
                    20),

                const Text(
                  'Hi User 👋',
                  style: TextStyle(
                    color:
                    Colors.white,
                    fontSize:
                    24,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                    height:
                    4),

                const Text(
                  'Temukan tempat belajar terbaik',
                  style: TextStyle(
                    color:
                    Colors.white70,
                  ),
                ),

                const SizedBox(
                    height:
                    20),

                TextField(
                  onChanged:
                      (value) {

                    setState(() {

                      searchText =
                          value
                              .toLowerCase();
                    });
                  },

                  decoration:
                  InputDecoration(
                    hintText:
                    'Cari tempat...',
                    prefixIcon:
                    const Icon(
                      Icons.search,
                    ),

                    filled:
                    true,

                    fillColor:
                    Colors.white,

                    border:
                    OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(
                          18),
                      borderSide:
                      BorderSide.none,
                    ),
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
                'approvalStatus',
                isEqualTo:
                'approved',
              )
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
                    snapshot.data!.docs
                        .isEmpty) {

                  return const Center(
                    child: Text(
                      'Belum ada tempat yang disetujui admin',
                    ),
                  );
                }

                final places =
                snapshot
                    .data!.docs
                    .where((doc) {

                  final title =
                  doc['title']
                      .toString()
                      .toLowerCase();

                  final location =
                  doc['location']
                      .toString()
                      .toLowerCase();

                  return title.contains(
                      searchText) ||
                      location.contains(
                          searchText);
                }).toList();

                if (places
                    .isEmpty) {

                  return const Center(
                    child: Text(
                      'Tempat tidak ditemukan',
                    ),
                  );
                }

                return ListView.builder(
                  padding:
                  const EdgeInsets.all(
                      20),

                  itemCount:
                  places.length,

                  itemBuilder:
                      (context,
                      index) {

                    final place =
                    places[index];

                    final image =
                    place['image'];

                    return GestureDetector(
                      onTap: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) =>
                                DetailScreen(
                                  title:
                                  place['title'],
                                  rating:
                                  place['rating'],
                                  location:
                                  place['location'],
                                  image:
                                  image,
                                  isFav:
                                  place['favorite'],
                                  description:
                                  place['description'],
                                  facilities:
                                  List<String>.from(
                                      place['facilities']),
                                  status:
                                  place['status'],
                                  kursi:
                                  place['kursi'],
                                ),
                          ),
                        );
                      },

                      child: Container(
                        margin:
                        const EdgeInsets.only(
                            bottom:
                            18),

                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,

                          borderRadius:
                          BorderRadius.circular(
                              24),

                          boxShadow: [

                            BoxShadow(
                              color:
                              Colors.black
                                  .withOpacity(
                                  0.06),

                              blurRadius:
                              15,

                              offset:
                              const Offset(
                                  0,
                                  6),
                            ),
                          ],
                        ),

                        child:
                        Padding(
                          padding:
                          const EdgeInsets.all(
                              14),

                          child:
                          Row(
                            children: [

                              ClipRRect(
                                borderRadius:
                                BorderRadius.circular(
                                    18),

                                child:
                                image.startsWith(
                                    'assets/')
                                    ? Image.asset(
                                  image,
                                  width:
                                  95,
                                  height:
                                  95,
                                  fit:
                                  BoxFit.cover,
                                )
                                    : Image.memory(
                                  base64Decode(
                                      image),
                                  width:
                                  95,
                                  height:
                                  95,
                                  fit:
                                  BoxFit.cover,
                                ),
                              ),

                              const SizedBox(
                                  width:
                                  16),

                              Expanded(
                                child:
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,

                                  children: [

                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,

                                      children: [

                                        Expanded(
                                          child:
                                          Text(
                                            place['title'],
                                            style:
                                            const TextStyle(
                                              fontWeight:
                                              FontWeight.bold,
                                              fontSize:
                                              18,
                                            ),
                                          ),
                                        ),

                                        Container(
                                          padding:
                                          const EdgeInsets.symmetric(
                                            horizontal:
                                            10,
                                            vertical:
                                            5,
                                          ),

                                          decoration:
                                          BoxDecoration(
                                            color:
                                            Colors.orange
                                                .withOpacity(
                                                0.15),

                                            borderRadius:
                                            BorderRadius.circular(
                                                20),
                                          ),

                                          child:
                                          Row(
                                            children: [

                                              const Icon(
                                                Icons.star,
                                                color:
                                                Colors.orange,
                                                size:
                                                16,
                                              ),

                                              const SizedBox(
                                                  width:
                                                  4),

                                              Text(
                                                place['rating']
                                                    .toString(),

                                                style:
                                                const TextStyle(
                                                  color:
                                                  Colors.orange,
                                                  fontWeight:
                                                  FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(
                                        height:
                                        10),

                                    Row(
                                      children: [

                                        const Icon(
                                          Icons.location_on,
                                          size:
                                          18,
                                          color:
                                          Colors.grey,
                                        ),

                                        const SizedBox(
                                            width:
                                            5),

                                        Expanded(
                                          child:
                                          Text(
                                            place['location'],

                                            maxLines:
                                            2,

                                            overflow:
                                            TextOverflow
                                                .ellipsis,

                                            style:
                                            const TextStyle(
                                              color:
                                              Colors.grey,
                                              fontSize:
                                              14,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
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
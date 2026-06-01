import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:studyroom_finder/Screen/detail_screen.dart';
import 'package:studyroom_finder/Screen/edit_place_screen.dart';
import 'package:studyroom_finder/Screen/add_place_screen.dart';
import 'package:studyroom_finder/Screen/owner_profile_screen.dart';

class HomeOwnerScreen extends StatefulWidget {
  const HomeOwnerScreen({super.key});

  @override
  State<HomeOwnerScreen> createState() =>
      _HomeOwnerScreenState();
}

class _HomeOwnerScreenState
    extends State<HomeOwnerScreen> {

  int currentIndex = 0;

  Future<void> deletePlace(
      String docId) async {

    await FirebaseFirestore
        .instance
        .collection('places')
        .doc(docId)
        .delete();
  }

  @override
  Widget build(BuildContext context) {

    final user =
        FirebaseAuth.instance
            .currentUser;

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

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder:
                    (context) =>
                const AddPlaceScreen(),
              ),
            );

          } else if (index ==
              2) {

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder:
                    (context) =>
                const OwnerProfileScreen(),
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
            Icon(Icons.add_box),
            label:
            'Add',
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
              bottom: 20,
            ),
            width: double.infinity,
            color:
            const Color(0xFF439435),

            child: const Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      color:
                      Colors.white,
                    ),
                    SizedBox(width: 5),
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

                SizedBox(
                    height: 20),

                Text(
                  'Hi Owner 👋',
                  style: TextStyle(
                    color:
                    Colors.white,
                    fontSize: 22,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                Text(
                  'Kelola tempat belajar kamu',
                  style: TextStyle(
                    color:
                    Colors.white70,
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
                'ownerId',
                isEqualTo:
                user?.uid,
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
                      'Belum ada tempat milik kamu',
                    ),
                  );
                }

                final places =
                    snapshot
                        .data!.docs;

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

                    final approval =
                        place['approvalStatus'] ??
                            'pending';

                    Color badgeColor =
                        Colors.orange;

                    String badgeText =
                        'Pending';

                    if (approval ==
                        'approved') {

                      badgeColor =
                          Colors.green;

                      badgeText =
                      'Approved';

                    } else if (approval ==
                        'rejected') {

                      badgeColor =
                          Colors.red;

                      badgeText =
                      'Rejected';
                    }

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

                      child: Column(
                        children: [

                          GestureDetector(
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

                            child: Row(
                              children: [

                                ClipRRect(
                                  borderRadius:
                                  BorderRadius.circular(
                                      15),

                                  child:
                                  image.startsWith(
                                      'assets/')
                                      ? Image.asset(
                                    image,
                                    width:
                                    90,
                                    height:
                                    90,
                                    fit:
                                    BoxFit.cover,
                                  )
                                      : Image.memory(
                                    base64Decode(
                                        image),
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
                                              badgeColor.withOpacity(
                                                  0.15),

                                              borderRadius:
                                              BorderRadius.circular(
                                                  20),
                                            ),

                                            child:
                                            Text(
                                              badgeText,
                                              style:
                                              TextStyle(
                                                color:
                                                badgeColor,
                                                fontWeight:
                                                FontWeight.bold,
                                                fontSize:
                                                12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(
                                          height:
                                          6),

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
                              ],
                            ),
                          ),

                          const SizedBox(
                              height:
                              15),

                          Row(
                            children: [

                              Expanded(
                                child:
                                ElevatedButton.icon(
                                  onPressed:
                                      () {

                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                            EditPlaceScreen(
                                              docId:
                                              place.id,
                                              place:
                                              place.data()
                                              as Map<String,
                                                  dynamic>,
                                            ),
                                      ),
                                    );
                                  },

                                  icon:
                                  const Icon(
                                    Icons.edit,
                                    color:
                                    Colors.white,
                                  ),

                                  label:
                                  const Text(
                                    'Edit',
                                    style:
                                    TextStyle(
                                      color:
                                      Colors.white,
                                    ),
                                  ),

                                  style:
                                  ElevatedButton.styleFrom(
                                    backgroundColor:
                                    Colors.blue,
                                  ),
                                ),
                              ),

                              const SizedBox(
                                  width:
                                  10),

                              Expanded(
                                child:
                                ElevatedButton.icon(
                                  onPressed:
                                      () {

                                    deletePlace(
                                        place.id);
                                  },

                                  icon:
                                  const Icon(
                                    Icons.delete,
                                    color:
                                    Colors.white,
                                  ),

                                  label:
                                  const Text(
                                    'Delete',
                                    style:
                                    TextStyle(
                                      color:
                                      Colors.white,
                                    ),
                                  ),

                                  style:
                                  ElevatedButton.styleFrom(
                                    backgroundColor:
                                    Colors.red,
                                  ),
                                ),
                              ),
                            ],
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
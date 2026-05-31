import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:studyroom_finder/Screen/detail_screen.dart';

class HomeUserScreen extends StatefulWidget {
  const HomeUserScreen({super.key});

  @override
  State<HomeUserScreen> createState() =>
      _HomeUserScreenState();
}

class _HomeUserScreenState
    extends State<HomeUserScreen> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FA),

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
                  'Hi User 👋',
                  style: TextStyle(
                    color:
                    Colors.white,
                    fontSize: 22,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                Text(
                  'Temukan tempat belajar terbaik',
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
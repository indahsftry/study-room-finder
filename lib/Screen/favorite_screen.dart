import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FA),

      body: Column(
        children: [

          // HEADER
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
              color: Color(0xFF439435),
              borderRadius:
              BorderRadius.only(
                bottomLeft:
                Radius.circular(30),
                bottomRight:
                Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [

                IconButton(
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),
                  onPressed: () =>
                      Navigator.pop(
                          context),
                ),

                const SizedBox(
                    height: 10),

                const Padding(
                  padding:
                  EdgeInsets.only(
                      left: 10),
                  child: Column(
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
                          FontWeight
                              .bold,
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
                      style:
                      TextStyle(
                        color:
                        Colors.grey,
                        fontSize:
                        16,
                      ),
                    ),
                  );
                }

                final favorites =
                    snapshot
                        .data!
                        .docs;

                return ListView.builder(
                  padding:
                  const EdgeInsets
                      .symmetric(
                    horizontal:
                    25,
                    vertical:
                    20,
                  ),

                  itemCount:
                  favorites.length,

                  itemBuilder:
                      (context,
                      index) {

                    final place =
                    favorites[
                    index];

                    return _buildFavoriteItem(
                      place.id,
                      place[
                      'title'] ??
                          '',
                      place[
                      'rating'] ??
                          '4.5',
                      place[
                      'location'] ??
                          '',
                      place[
                      'image'] ??
                          '',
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

  Widget _buildFavoriteItem(
      String docId,
      String title,
      String rating,
      String detail,
      String img,
      ) {
    return Container(
      margin:
      const EdgeInsets.only(
          bottom: 20),
      padding:
      const EdgeInsets.all(
          12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
            20),
        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(
                0.05),
            blurRadius: 10,
          )
        ],
      ),

      child: Row(
        children: [

          ClipRRect(
            borderRadius:
            BorderRadius.circular(
                15),
            child: img.startsWith(
                'assets/')
                ? Image.asset(
              img,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            )
                : Image.memory(
              base64Decode(
                  img),
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(
              width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,
                  children: [

                    Expanded(
                      child: Text(
                        title,
                        style:
                        const TextStyle(
                          fontWeight:
                          FontWeight
                              .bold,
                          fontSize:
                          16,
                        ),
                      ),
                    ),

                    GestureDetector(
                      onTap:
                          () async {

                        await FirebaseFirestore
                            .instance
                            .collection(
                            'places')
                            .doc(
                            docId)
                            .update({
                          'favorite':
                          false
                        });
                      },
                      child:
                      const Icon(
                        Icons.favorite,
                        color:
                        Colors.red,
                        size: 22,
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                    height: 5),

                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color:
                      Colors.orange,
                      size: 16,
                    ),
                    Text(
                      ' $rating ',
                      style:
                      const TextStyle(
                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                    height: 5),

                Text(
                  detail,
                  style:
                  const TextStyle(
                    color:
                    Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
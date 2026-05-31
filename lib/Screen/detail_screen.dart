import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  final String title;
  final String rating;
  final String location;
  final String image;
  final bool isFav;
  final String description;
  final List<String> facilities;
  final String status;
  final int kursi;

  const DetailScreen({
    super.key,
    required this.title,
    required this.rating,
    required this.location,
    required this.image,
    required this.isFav,
    required this.description,
    required this.facilities,
    required this.status,
    required this.kursi,
  });

  @override
  State<DetailScreen> createState() =>
      _DetailScreenState();
}

class _DetailScreenState
    extends State<DetailScreen> {

  bool favorite = false;

  final reviewController =
  TextEditingController();

  int selectedRating = 5;

  Future<String?> getPlaceId() async {

    final snapshot =
    await FirebaseFirestore
        .instance
        .collection('places')
        .where(
      'title',
      isEqualTo:
      widget.title,
    )
        .get();

    if (snapshot.docs.isNotEmpty) {
      return snapshot.docs.first.id;
    }

    return null;
  }

  Future<void> toggleFavorite() async {

    final docId =
    await getPlaceId();

    if (docId != null) {

      favorite = !favorite;

      await FirebaseFirestore
          .instance
          .collection('places')
          .doc(docId)
          .update({
        'favorite': favorite,
      });

      setState(() {});
    }
  }

  Future<void> submitReview()
  async {

    if (reviewController.text
        .trim()
        .isEmpty) return;

    final docId =
    await getPlaceId();

    final user =
        FirebaseAuth.instance
            .currentUser;

    if (docId == null ||
        user == null) return;

    await FirebaseFirestore
        .instance
        .collection('places')
        .doc(docId)
        .collection(
        'reviews')
        .add({

      'email':
      user.email,

      'review':
      reviewController.text
          .trim(),

      'rating':
      selectedRating,

      'createdAt':
      Timestamp.now(),
    });

    reviewController.clear();

    setState(() {
      selectedRating = 5;
    });
  }

  @override
  void initState() {
    super.initState();
    favorite = widget.isFav;
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      backgroundColor:
      Colors.white,

      body:
      SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [

            Stack(
              children: [

                widget.image
                    .startsWith(
                    'assets/')
                    ? Image.asset(
                  widget.image,
                  width: double
                      .infinity,
                  height: 250,
                  fit: BoxFit
                      .cover,
                )
                    : Image.memory(
                  base64Decode(
                      widget.image),
                  width: double
                      .infinity,
                  height: 250,
                  fit: BoxFit
                      .cover,
                ),

                SafeArea(
                  child: Padding(
                    padding:
                    const EdgeInsets
                        .all(15),
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                      children: [

                        CircleAvatar(
                          backgroundColor:
                          Colors
                              .white,
                          child:
                          IconButton(
                            icon:
                            const Icon(
                              Icons
                                  .arrow_back,
                              color: Colors
                                  .black,
                            ),
                            onPressed:
                                () =>
                                Navigator.pop(
                                    context),
                          ),
                        ),

                        CircleAvatar(
                          backgroundColor:
                          Colors
                              .white,
                          child:
                          IconButton(
                            onPressed:
                            toggleFavorite,
                            icon:
                            Icon(
                              favorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors
                                  .red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding:
              const EdgeInsets
                  .all(20),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [

                  Text(
                    widget.title,
                    style:
                    const TextStyle(
                      fontSize: 24,
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),

                  const SizedBox(
                      height: 8),

                  Text(
                    widget.location,
                    style:
                    const TextStyle(
                      color:
                      Colors.grey,
                    ),
                  ),

                  const SizedBox(
                      height: 10),

                  Row(
                    children: [

                      const Icon(
                        Icons.star,
                        color: Colors
                            .orange,
                      ),

                      Text(
                        " ${widget.rating}",
                      ),

                      const SizedBox(
                          width: 20),

                      Text(
                        widget.status
                            .toUpperCase(),
                      ),
                    ],
                  ),

                  const SizedBox(
                      height: 10),

                  Text(
                    "${widget.kursi} kursi tersedia",
                  ),

                  const SizedBox(
                      height: 25),

                  const Text(
                    "Fasilitas",
                    style:
                    TextStyle(
                      fontSize: 18,
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),

                  const SizedBox(
                      height: 10),

                  Wrap(
                    spacing: 10,
                    children: widget
                        .facilities
                        .map(
                          (f) =>
                          Chip(
                            label:
                            Text(
                                f),
                          ),
                    )
                        .toList(),
                  ),

                  const SizedBox(
                      height: 25),

                  const Text(
                    "Deskripsi",
                    style:
                    TextStyle(
                      fontSize: 18,
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),

                  const SizedBox(
                      height: 10),

                  Text(
                    widget.description
                        .isEmpty
                        ? "Belum ada deskripsi"
                        : widget
                        .description,
                  ),

                  const SizedBox(
                      height: 30),

                  const Text(
                    "Tambah Review",
                    style:
                    TextStyle(
                      fontSize: 18,
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),

                  const SizedBox(
                      height: 15),

                  DropdownButtonFormField<int>(
                    value:
                    selectedRating,
                    items: List.generate(
                      5,
                          (index) =>
                          DropdownMenuItem(
                            value:
                            index +
                                1,
                            child: Text(
                              "${index + 1} ⭐",
                            ),
                          ),
                    ),
                    onChanged: (v) {
                      setState(() {
                        selectedRating =
                        v!;
                      });
                    },
                  ),

                  const SizedBox(
                      height: 10),

                  TextField(
                    controller:
                    reviewController,
                    maxLines: 3,
                    decoration:
                    InputDecoration(
                      hintText:
                      'Tulis review...',
                      border:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(
                            12),
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 10),

                  ElevatedButton(
                    onPressed:
                    submitReview,
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(
                          0xFF439435),
                    ),
                    child:
                    const Text(
                      'Kirim Review',
                      style:
                      TextStyle(
                        color: Colors
                            .white,
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 30),

                  const Text(
                    "Review",
                    style:
                    TextStyle(
                      fontSize: 18,
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),

                  const SizedBox(
                      height: 15),

                  FutureBuilder<
                      String?>(
                    future:
                    getPlaceId(),
                    builder:
                        (context,
                        placeSnap) {

                      if (!placeSnap
                          .hasData) {
                        return const SizedBox();
                      }

                      return StreamBuilder<
                          QuerySnapshot>(
                        stream:
                        FirebaseFirestore
                            .instance
                            .collection(
                            'places')
                            .doc(placeSnap
                            .data)
                            .collection(
                            'reviews')
                            .orderBy(
                            'createdAt',
                            descending:
                            true)
                            .snapshots(),

                        builder:
                            (context,
                            snapshot) {

                          if (!snapshot
                              .hasData ||
                              snapshot
                                  .data!
                                  .docs
                                  .isEmpty) {

                            return const Text(
                              'Belum ada review',
                            );
                          }

                          return Column(
                            children:
                            snapshot
                                .data!
                                .docs
                                .map(
                                  (
                                  doc,
                                  ) {

                                return Card(
                                  child:
                                  ListTile(
                                    title:
                                    Text(
                                      doc['email'],
                                    ),
                                    subtitle:
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [

                                        Text(
                                          "${doc['rating']} ⭐",
                                        ),

                                        Text(
                                          doc['review'],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            )
                                .toList(),
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(
                      height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
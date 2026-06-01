
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:studyroom_finder/Screen/manage_user_screen.dart';
import 'package:studyroom_finder/Screen/admin_profile_screen.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() =>
      _AdminScreenState();
}

class _AdminScreenState
    extends State<AdminScreen> {

  int currentIndex = 0;

  Future<void> approvePlace(
      String docId) async {

    await FirebaseFirestore
        .instance
        .collection('places')
        .doc(docId)
        .update({
      'approvalStatus':
      'approved',
    });
  }

  Future<void> deletePlace(
      String docId) async {

    await FirebaseFirestore
        .instance
        .collection('places')
        .doc(docId)
        .delete();
  }

  @override
  Widget build(
      BuildContext context) {

    return DefaultTabController(
      length: 2,

      child: Scaffold(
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
                  const ManageUserScreen(),
                ),
              );

            } else if (index ==
                2) {

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder:
                      (context) =>
                  const AdminProfileScreen(),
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

        appBar: AppBar(
          backgroundColor:
          const Color(
              0xFF439435),

          title: const Text(
            'Admin Dashboard',
            style: TextStyle(
              color:
              Colors.white,
            ),
          ),

          bottom:
          const TabBar(
            labelColor:
            Colors.white,
            tabs: [

              Tab(
                text:
                'Pending',
              ),

              Tab(
                text:
                'Approved',
              ),
            ],
          ),
        ),

        body:
        TabBarView(
          children: [

            buildList(
                'pending'),

            buildList(
                'approved'),
          ],
        ),
      ),
    );
  }

  Widget buildList(
      String status) {

    return StreamBuilder<
        QuerySnapshot>(
      stream:
      FirebaseFirestore
          .instance
          .collection(
          'places')
          .where(
        'approvalStatus',
        isEqualTo:
        status,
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

          return Center(
            child: Text(
              status ==
                  'pending'
                  ? 'Tidak ada tempat pending'
                  : 'Belum ada tempat approved',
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

            return Card(
              margin:
              const EdgeInsets.only(
                  bottom:
                  15),

              child:
              Padding(
                padding:
                const EdgeInsets.all(
                    15),

                child:
                Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [

                    Text(
                      place['title'],
                      style:
                      const TextStyle(
                        fontSize:
                        18,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height:
                        5),

                    Text(
                      place['location'],
                    ),

                    const SizedBox(
                        height:
                        5),

                    Text(
                      place['ownerEmail'],
                      style:
                      const TextStyle(
                        color:
                        Colors.grey,
                      ),
                    ),

                    if (status ==
                        'pending')
                      Padding(
                        padding:
                        const EdgeInsets.only(
                            top:
                            15),

                        child: Row(
                          children: [

                            Expanded(
                              child:
                              ElevatedButton(
                                onPressed:
                                    () {
                                  approvePlace(
                                    place.id,
                                  );
                                },

                                style:
                                ElevatedButton.styleFrom(
                                  backgroundColor:
                                  Colors.green,
                                ),

                                child:
                                const Text(
                                  'Approve',
                                  style:
                                  TextStyle(
                                    color:
                                    Colors.white,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(
                                width:
                                10),

                            Expanded(
                              child:
                              ElevatedButton(
                                onPressed:
                                    () {
                                  deletePlace(
                                    place.id,
                                  );
                                },

                                style:
                                ElevatedButton.styleFrom(
                                  backgroundColor:
                                  Colors.red,
                                ),

                                child:
                                const Text(
                                  'Delete',
                                  style:
                                  TextStyle(
                                    color:
                                    Colors.white,
                                  ),
                                ),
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
    );
  }
}
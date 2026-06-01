import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:studyroom_finder/Screen/admin_screen.dart';
import 'package:studyroom_finder/Screen/admin_profile_screen.dart';

class ManageUserScreen extends StatefulWidget {
  const ManageUserScreen({super.key});

  @override
  State<ManageUserScreen> createState() =>
      _ManageUserScreenState();
}

class _ManageUserScreenState
    extends State<ManageUserScreen> {

  int currentIndex = 1;

  Future<void> deleteUser(
      String docId) async {

    await FirebaseFirestore
        .instance
        .collection('users')
        .doc(docId)
        .delete();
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
                const AdminScreen(),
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
          'Kelola User & Owner',
          style: TextStyle(
            color:
            Colors.white,
          ),
        ),
      ),

      body:
      StreamBuilder<
          QuerySnapshot>(
        stream:
        FirebaseFirestore
            .instance
            .collection(
            'users')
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
                'Belum ada user',
              ),
            );
          }

          final users =
              snapshot
                  .data!.docs;

          return ListView.builder(
            padding:
            const EdgeInsets.all(
                20),

            itemCount:
            users.length,

            itemBuilder:
                (context,
                index) {

              final user =
              users[index];

              final role =
              user['role'];

              Color roleColor =
              role ==
                  'owner'
                  ? Colors.orange
                  : Colors.blue;

              return Card(
                margin:
                const EdgeInsets.only(
                    bottom:
                    15),

                child:
                ListTile(
                  leading:
                  CircleAvatar(
                    backgroundColor:
                    roleColor
                        .withOpacity(
                        0.2),

                    child: Icon(
                      role ==
                          'owner'
                          ? Icons.store
                          : Icons.person,
                      color:
                      roleColor,
                    ),
                  ),

                  title:
                  Text(
                    user['email'],
                  ),

                  subtitle:
                  Text(
                    role
                        .toUpperCase(),
                  ),

                  trailing:
                  IconButton(
                    onPressed:
                        () {

                      showDialog(
                        context:
                        context,

                        builder:
                            (context) {

                          return AlertDialog(
                            title:
                            const Text(
                              'Hapus akun?',
                            ),

                            content:
                            const Text(
                              'Yakin ingin menghapus akun ini?',
                            ),

                            actions: [

                              TextButton(
                                onPressed:
                                    () {
                                  Navigator.pop(
                                      context);
                                },

                                child:
                                const Text(
                                  'Batal',
                                ),
                              ),

                              TextButton(
                                onPressed:
                                    () {

                                  deleteUser(
                                    user.id,
                                  );

                                  Navigator.pop(
                                      context);
                                },

                                child:
                                const Text(
                                  'Delete',
                                  style:
                                  TextStyle(
                                    color:
                                    Colors.red,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },

                    icon:
                    const Icon(
                      Icons.delete,
                      color:
                      Colors.red,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditPlaceScreen extends StatefulWidget {

  final String docId;
  final Map<String, dynamic> place;

  const EditPlaceScreen({
    super.key,
    required this.docId,
    required this.place,
  });

  @override
  State<EditPlaceScreen> createState() =>
      _EditPlaceScreenState();
}

class _EditPlaceScreenState
    extends State<EditPlaceScreen> {

  late TextEditingController
  nameController;

  late TextEditingController
  locationController;

  late TextEditingController
  descController;

  late TextEditingController
  kursiController;

  late String status;

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(
          text:
          widget.place['title'],
        );

    locationController =
        TextEditingController(
          text:
          widget.place['location'],
        );

    descController =
        TextEditingController(
          text:
          widget.place['description'],
        );

    kursiController =
        TextEditingController(
          text:
          widget.place['kursi']
              .toString(),
        );

    status =
    widget.place['status'];
  }

  Future<void> updatePlace()
  async {

    await FirebaseFirestore
        .instance
        .collection(
        'places')
        .doc(
        widget.docId)
        .update({

      'title':
      nameController.text
          .trim(),

      'location':
      locationController
          .text
          .trim(),

      'description':
      descController.text
          .trim(),

      'status':
      status,

      'kursi':
      int.tryParse(
          kursiController.text) ??
          0,

      'approvalStatus':
      'pending',
    });

    if (mounted) {

      ScaffoldMessenger.of(
          context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Tempat berhasil diupdate & menunggu approval admin',
          ),
        ),
      );

      Navigator.pop(
          context);
    }
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Tempat',
        ),
      ),

      body:
      SingleChildScrollView(
        padding:
        const EdgeInsets.all(
            20),

        child: Column(
          children: [

            TextField(
              controller:
              nameController,
              decoration:
              const InputDecoration(
                labelText:
                'Nama Tempat',
              ),
            ),

            const SizedBox(
                height: 15),

            TextField(
              controller:
              locationController,
              decoration:
              const InputDecoration(
                labelText:
                'Lokasi',
              ),
            ),

            const SizedBox(
                height: 15),

            TextField(
              controller:
              descController,
              maxLines: 3,
              decoration:
              const InputDecoration(
                labelText:
                'Deskripsi',
              ),
            ),

            const SizedBox(
                height: 15),

            DropdownButtonFormField(
              value:
              status,
              items: const [

                DropdownMenuItem(
                  value:
                  'open',
                  child:
                  Text('Open'),
                ),

                DropdownMenuItem(
                  value:
                  'close',
                  child:
                  Text('Close'),
                ),
              ],

              onChanged:
                  (v) {

                setState(() {
                  status = v!;
                });
              },
            ),

            const SizedBox(
                height: 15),

            TextField(
              controller:
              kursiController,
              keyboardType:
              TextInputType.number,
              decoration:
              const InputDecoration(
                labelText:
                'Kursi',
              ),
            ),

            const SizedBox(
                height: 30),

            ElevatedButton(
              onPressed:
              updatePlace,
              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                const Color(
                    0xFF439435),
                minimumSize:
                const Size(
                    double.infinity,
                    50),
              ),

              child:
              const Text(
                'Simpan',
                style:
                TextStyle(
                  color:
                  Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
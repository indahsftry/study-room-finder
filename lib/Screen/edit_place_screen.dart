import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditPlaceScreen extends StatefulWidget {
  final String docId;
  final String status;
  final int kursi;

  const EditPlaceScreen({
    super.key,
    required this.docId,
    required this.status,
    required this.kursi,
  });

  @override
  State<EditPlaceScreen> createState() =>
      _EditPlaceScreenState();
}

class _EditPlaceScreenState
    extends State<EditPlaceScreen> {

  late TextEditingController kursiController;
  late String status;

  @override
  void initState() {
    super.initState();

    status = widget.status;

    kursiController =
        TextEditingController(
          text:
          widget.kursi.toString(),
        );
  }

  Future<void> updatePlace() async {

    await FirebaseFirestore
        .instance
        .collection('places')
        .doc(widget.docId)
        .update({

      'status': status,

      'kursi':
      int.tryParse(
          kursiController.text) ??
          0,
    });

    ScaffoldMessenger.of(
        context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Tempat berhasil diupdate',
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
        const Text(
            'Edit Tempat'),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(
            25),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [

            const Text(
              'Status Tempat',
              style: TextStyle(
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
                height: 10),

            DropdownButtonFormField(
              value: status,
              items: const [

                DropdownMenuItem(
                  value: 'open',
                  child:
                  Text('Open'),
                ),

                DropdownMenuItem(
                  value: 'close',
                  child:
                  Text('Close'),
                ),
              ],
              onChanged: (v) {
                setState(() {
                  status = v!;
                });
              },
            ),

            const SizedBox(
                height: 25),

            const Text(
              'Kursi Tersedia',
              style: TextStyle(
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
                height: 10),

            TextField(
              controller:
              kursiController,
              keyboardType:
              TextInputType
                  .number,
              decoration:
              InputDecoration(
                hintText:
                'Jumlah kursi',
                filled: true,
                fillColor:
                Colors.grey[100],
                border:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(
                      12),
                  borderSide:
                  BorderSide.none,
                ),
              ),
            ),

            const SizedBox(
                height: 35),

            ElevatedButton(
              onPressed:
              updatePlace,
              style:
              ElevatedButton
                  .styleFrom(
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
                'Update',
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
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AddPlaceScreen extends StatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  State<AddPlaceScreen> createState() =>
      _AddPlaceScreenState();
}

class _AddPlaceScreenState
    extends State<AddPlaceScreen> {

  final nameController =
  TextEditingController();

  final locationController =
  TextEditingController();

  final descController =
  TextEditingController();

  final facilityController =
  TextEditingController();

  final kursiController =
  TextEditingController();

  bool wifi = false;
  bool colokan = false;
  bool ac = false;

  String status = 'open';

  List<String> customFacilities = [];

  XFile? selectedImage;

  Future<void> pickImage() async {

    final picker = ImagePicker();

    final pickedFile =
    await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 60,
    );

    if (pickedFile != null) {

      setState(() {
        selectedImage =
            pickedFile;
      });
    }
  }

  Future<String?> convertImageToBase64()
  async {

    if (selectedImage == null) {
      return null;
    }

    if (kIsWeb) {

      final bytes =
      await selectedImage!
          .readAsBytes();

      return base64Encode(bytes);

    } else {

      final bytes =
      await File(
          selectedImage!.path)
          .readAsBytes();

      return base64Encode(bytes);
    }
  }

  void addCustomFacility() {

    if (facilityController
        .text
        .trim()
        .isEmpty) {
      return;
    }

    setState(() {

      customFacilities.add(
        facilityController.text
            .trim(),
      );

      facilityController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      Colors.white,

      appBar: AppBar(
        backgroundColor:
        Colors.white,
        title: const Text(
          'Tambah Tempat Baru',
          style: TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body:
      SingleChildScrollView(
        padding:
        const EdgeInsets.all(25),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [

            const Text(
              'Foto Tempat',
              style: TextStyle(
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
                height: 10),

            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 180,
                width:
                double.infinity,
                decoration:
                BoxDecoration(
                  color:
                  Colors.green[50],
                  borderRadius:
                  BorderRadius.circular(
                      15),
                ),

                child:
                selectedImage ==
                    null
                    ? const Column(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .center,
                  children: [
                    Icon(
                      Icons.image_outlined,
                      size: 50,
                    ),
                    SizedBox(
                        height: 10),
                    Text(
                        'Upload Foto'),
                  ],
                )
                    : ClipRRect(
                  borderRadius:
                  BorderRadius.circular(
                      15),
                  child: kIsWeb
                      ? Image.network(
                    selectedImage!
                        .path,
                    fit: BoxFit.cover,
                  )
                      : Image.file(
                    File(
                      selectedImage!
                          .path,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            const SizedBox(
                height: 25),

            _buildLabel(
                "Nama Tempat"),
            _buildTextField(
              "Contoh: Sreca Coffee",
              controller:
              nameController,
            ),

            const SizedBox(
                height: 20),

            _buildLabel(
                "Lokasi"),
            _buildTextField(
              "Contoh: Padang",
              controller:
              locationController,
            ),

            const SizedBox(
                height: 20),

            _buildLabel(
                "Deskripsi"),
            _buildTextField(
              "Deskripsi tempat...",
              maxLines: 4,
              controller:
              descController,
            ),

            const SizedBox(
                height: 20),

            _buildLabel(
                "Status Tempat"),

            DropdownButtonFormField(
              value: status,
              items: const [
                DropdownMenuItem(
                  value: 'open',
                  child: Text('Open'),
                ),
                DropdownMenuItem(
                  value: 'close',
                  child: Text('Close'),
                ),
              ],
              onChanged: (v) {
                setState(() {
                  status = v!;
                });
              },
              decoration:
              InputDecoration(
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
                height: 20),

            _buildLabel(
                "Kursi Tersedia"),

            _buildTextField(
              "Contoh: 12",
              controller:
              kursiController,
            ),

            const SizedBox(
                height: 25),

            const Text(
              'Fasilitas',
              style: TextStyle(
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
                height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [

                FilterChip(
                  label:
                  const Text(
                      'WiFi'),
                  selected:
                  wifi,
                  onSelected:
                      (v) {
                    setState(() {
                      wifi = v;
                    });
                  },
                ),

                FilterChip(
                  label:
                  const Text(
                      'Colokan'),
                  selected:
                  colokan,
                  onSelected:
                      (v) {
                    setState(() {
                      colokan = v;
                    });
                  },
                ),

                FilterChip(
                  label:
                  const Text(
                      'AC'),
                  selected:
                  ac,
                  onSelected:
                      (v) {
                    setState(() {
                      ac = v;
                    });
                  },
                ),

                ...customFacilities.map(
                      (e) => Chip(
                    label: Text(e),
                  ),
                ),
              ],
            ),

            const SizedBox(
                height: 20),

            Row(
              children: [

                Expanded(
                  child:
                  _buildTextField(
                    "Tambah fasilitas lain",
                    controller:
                    facilityController,
                  ),
                ),

                const SizedBox(
                    width: 10),

                ElevatedButton(
                  onPressed:
                  addCustomFacility,
                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(
                        0xFF439435),
                  ),
                  child:
                  const Icon(
                    Icons.add,
                    color:
                    Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(
                height: 40),

            ElevatedButton(
              onPressed:
                  () async {

                final imageBase64 =
                await convertImageToBase64();

                final user =
                    FirebaseAuth
                        .instance
                        .currentUser;

                List<String>
                facilities = [

                  if (wifi)
                    'WiFi',
                  if (colokan)
                    'Colokan',
                  if (ac)
                    'AC',

                  ...customFacilities,
                ];

                await FirebaseFirestore
                    .instance
                    .collection(
                    'places')
                    .add({

                  'title':
                  nameController.text.trim(),

                  'location':
                  locationController.text.trim(),

                  'description':
                  descController.text.trim(),

                  'rating':
                  '4.5',

                  'image':
                  imageBase64 ??
                      'assets/images/login_header.png',

                  'favorite':
                  false,

                  'ownerId':
                  user?.uid,

                  'ownerEmail':
                  user?.email,

                  'facilities':
                  facilities,

                  'status':
                  status,

                  'kursi':
                  int.tryParse(
                      kursiController.text) ?? 0,

                  'approvalStatus':
                  'pending',

                  'createdAt':
                  Timestamp.now(),
                });

                ScaffoldMessenger.of(
                    context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Tempat berhasil ditambahkan & menunggu approval admin',
                    ),
                  ),
                );

                Navigator.pop(context);
              },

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
                'Submit',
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

  Widget _buildLabel(
      String text) {

    return Padding(
      padding:
      const EdgeInsets.only(
          bottom: 8),
      child: Text(
        text,
        style:
        const TextStyle(
          fontWeight:
          FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTextField(
      String hint, {
        int maxLines = 1,
        TextEditingController?
        controller,
      }) {

    return TextField(
      controller:
      controller,
      maxLines:
      maxLines,
      decoration:
      InputDecoration(
        hintText:
        hint,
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
    );
  }
}
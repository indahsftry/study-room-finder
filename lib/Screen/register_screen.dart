import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  bool _isObscurePassword = true;
  bool _isObscureConfirm = true;

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  final confirmController =
  TextEditingController();

  final usernameController =
  TextEditingController();

  String selectedRole = 'user';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Column(
          children: [

            Container(
              height: 220,
              width: double.infinity,
              decoration:
              const BoxDecoration(
                image:
                DecorationImage(
                  image: AssetImage(
                    'assets/images/login_header.png',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Transform.translate(
              offset:
              const Offset(0, -30),
              child: Container(
                padding:
                const EdgeInsets.all(
                    30),
                decoration:
                const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.only(
                    topLeft:
                    Radius.circular(
                        30),
                    topRight:
                    Radius.circular(
                        30),
                  ),
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [

                    const Center(
                      child: Text(
                        'Create Account',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight:
                          FontWeight
                              .bold,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 25),

                    _buildLabel(
                        "Username"),
                    _buildTextField(
                      hint:
                      "Indah Safitri",
                      icon: Icons
                          .person_outline,
                      controller:
                      usernameController,
                    ),

                    const SizedBox(
                        height: 15),

                    _buildLabel(
                        "Email"),
                    _buildTextField(
                      hint: "Email",
                      icon: Icons
                          .email_outlined,
                      controller:
                      emailController,
                    ),

                    const SizedBox(
                        height: 15),

                    _buildLabel(
                        "Password"),
                    _buildTextField(
                      hint:
                      "Password",
                      icon: Icons
                          .lock_outline,
                      isPassword:
                      true,
                      obscureText:
                      _isObscurePassword,
                      controller:
                      passwordController,
                      onToggle: () {
                        setState(() {
                          _isObscurePassword =
                          !_isObscurePassword;
                        });
                      },
                    ),

                    const SizedBox(
                        height: 15),

                    _buildLabel(
                        "Konfirmasi Password"),
                    _buildTextField(
                      hint:
                      "Konfirmasi",
                      icon: Icons
                          .lock_outline,
                      isPassword:
                      true,
                      obscureText:
                      _isObscureConfirm,
                      controller:
                      confirmController,
                      onToggle: () {
                        setState(() {
                          _isObscureConfirm =
                          !_isObscureConfirm;
                        });
                      },
                    ),

                    const SizedBox(
                        height: 20),

                    _buildLabel(
                        "Daftar Sebagai"),

                    Row(
                      children: [

                        Expanded(
                          child:
                          RadioListTile(
                            value:
                            'user',
                            groupValue:
                            selectedRole,
                            title:
                            const Text(
                                'Pengguna'),
                            onChanged:
                                (value) {
                              setState(
                                      () {
                                    selectedRole =
                                    value!;
                                  });
                            },
                          ),
                        ),

                        Expanded(
                          child:
                          RadioListTile(
                            value:
                            'owner',
                            groupValue:
                            selectedRole,
                            title:
                            const Text(
                                'Owner'),
                            onChanged:
                                (value) {
                              setState(
                                      () {
                                    selectedRole =
                                    value!;
                                  });
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 25),

                    ElevatedButton(
                      onPressed:
                      registerUser,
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
                        'Register',
                        style:
                        TextStyle(
                          color: Colors
                              .white,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 15),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .center,
                      children: [

                        const Text(
                          "Already have account?",
                        ),

                        GestureDetector(
                          onTap: () =>
                              Navigator.pop(
                                  context),
                          child:
                          const Text(
                            " Login",
                            style:
                            TextStyle(
                              color:
                              Colors.green,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future registerUser() async {

    if (passwordController.text !=
        confirmController.text) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
              'Password tidak sama'),
        ),
      );
      return;
    }

    try {

      final credential =
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: emailController.text
            .trim(),
        password:
        passwordController.text
            .trim(),
      );

      await FirebaseFirestore
          .instance
          .collection('users')
          .doc(credential.user!.uid)
          .set({

        'username':
        usernameController.text
            .trim(),

        'email':
        emailController.text
            .trim(),

        'role':
        selectedRole,
      });

      Navigator.pushReplacementNamed(
          context,
          '/login');

    } on FirebaseAuthException catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
          Text(e.message ??
              'Error'),
        ),
      );
    }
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

  Widget _buildTextField({
    required String hint,
    required IconData icon,
    TextEditingController?
    controller,
    bool isPassword =
    false,
    bool obscureText =
    false,
    VoidCallback?
    onToggle,
  }) {
    return TextField(
      controller:
      controller,
      obscureText:
      isPassword
          ? obscureText
          : false,
      decoration:
      InputDecoration(
        hintText: hint,
        prefixIcon:
        Icon(icon),
        suffixIcon:
        isPassword
            ? IconButton(
          icon: Icon(
            obscureText
                ? Icons
                .visibility_off_outlined
                : Icons
                .visibility_outlined,
          ),
          onPressed:
          onToggle,
        )
            : null,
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
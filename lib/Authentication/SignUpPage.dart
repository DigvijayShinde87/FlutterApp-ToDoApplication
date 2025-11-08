import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController mobileNoController = TextEditingController();

  bool _showPassword = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "SignUp Page",
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "SignUp Page",
            style: TextStyle(
              fontSize: 16,
              color: Colors.orange,
              fontWeight: FontWeight.w900,
            ),
          ),

          //Name Controller
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              controller: nameController,
              style: const TextStyle(color: Colors.white, fontSize: 20),
              decoration: InputDecoration(
                hintText: "Enter Ur name..",
                hintStyle: const TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 15,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),
          ),
          //Email Controller
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              controller: emailController,
              style: const TextStyle(color: Colors.white, fontSize: 20),
              decoration: InputDecoration(
                hintText: "Enter Ur Email..",
                hintStyle: const TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 15,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),
          ),

          //passWord Controller
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              controller: passwordController,
              style: const TextStyle(color: Colors.white, fontSize: 20),
              obscureText: _showPassword,
              decoration: InputDecoration(
                hintText: "Enter Ur Password..",
                hintStyle: const TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 15,
                ),

                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
                suffixIcon: GestureDetector(
                  onTap: () {
                    _showPassword = !_showPassword;
                    setState(() {});
                  },
                  child: Icon(
                    (_showPassword) ? Icons.visibility_off : Icons.visibility,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              controller: mobileNoController,
              style: const TextStyle(color: Colors.white, fontSize: 20),
              decoration: InputDecoration(
                hintText: "Enter Ur Mobile number..",
                hintStyle: const TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 15,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          GestureDetector(
            onTap: () async {
              if (nameController.text.trim().toString().isNotEmpty &&
                  emailController.text.trim().toString().isNotEmpty &&
                  passwordController.text.trim().isNotEmpty &&
                  mobileNoController.text.trim().toString().isNotEmpty) {
                try {
                  await FirebaseAuth.instance.createUserWithEmailAndPassword(
                    email: emailController.text.trim().toString(),
                    password: passwordController.text.trim().toString(),
                  );
                  log("User Signup");

                  Map<String, dynamic> userData = {
                    "name": nameController.text.trim().toString(),
                    "email": emailController.text.trim().toString(),
                    "password": passwordController.text.trim().toString(),
                    "mobile_no": mobileNoController.text.trim().toString(),
                  };

                  await FirebaseFirestore.instance
                      .collection("UserInfo")
                      .doc(passwordController.text.trim().toString())
                      .set(userData);

                  log("Data Stored in Databse");

                  nameController.clear();
                  emailController.clear();
                  passwordController.clear();
                  mobileNoController.clear();

                  setState(() {});

                  log("USer Create Succesfully");

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "SignUp Succesfully",
                        style: TextStyle(fontSize: 20, color: Colors.green),
                      ),
                    ),
                  );

                  Navigator.of(context).pop();
                } on FirebaseAuthException catch (error) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        error.code,
                        style: TextStyle(fontSize: 20, color: Colors.red),
                      ),
                    ),
                  );
                }
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Enter Valid Fields",
                      style: TextStyle(fontSize: 20, color: Colors.red),
                    ),
                  ),
                );
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(25),
              ),
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
              child: Text(
                "SignUp Here",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.orange,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
